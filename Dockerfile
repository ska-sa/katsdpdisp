ARG KATSDPDOCKERBASE_REGISTRY=harbor.sdp.kat.ac.za/dpp

FROM $KATSDPDOCKERBASE_REGISTRY/docker-base-build AS build

COPY --chown=kat:kat requirements.txt /tmp/install/
RUN uv pip install --no-deps -r /tmp/install/requirements.txt && \
    uv pip check


# Install the package
COPY --chown=kat:kat . /tmp/install/katsdpdisp

RUN cd /tmp/install/katsdpdisp && \
    uv pip install --no-deps . && \
    uv pip check
#######################################################################

FROM $KATSDPDOCKERBASE_REGISTRY/docker-base-runtime
LABEL maintainer="sdpdev+katsdpdisp@ska.ac.za"

COPY --from=build --chown=kat:kat /home/kat/ve3 /home/kat/ve3
ENV PATH="$PATH_PYTHON3" VIRTUAL_ENV="$VIRTUAL_ENV_PYTHON3"
