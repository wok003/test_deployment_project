FROM python:3.12-slim AS base
WORKDIR /app
ENV PYTHONUNBUFFERED=1

FROM base AS dev
RUN apt-get update \
 && apt-get install -y --no-install-recommends git \
 && rm -rf /var/lib/apt/lists/*

# Last stage = default build = what ships
FROM base AS prod
COPY app.py .
USER nobody
CMD ["python", "app.py"]