From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Prometheus 2.26.0 + exporter updates
Date: Wed, 12 May 2021 01:10:06 +0000
Message-ID: <122637.c839357674@nixpkgs.nixlore.dev>
In-Reply-To: <122637@nixpkgs.nixlore.dev>
References: <122637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122637#issuecomment-839357674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122637` at b3d30fac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- prom2json
- prometheus
- prometheus-artifactory-exporter
- prometheus-aws-s3-exporter
- prometheus-bind-exporter
- prometheus-bird-exporter
- prometheus-blackbox-exporter
- prometheus-collectd-exporter
- prometheus-domain-exporter
- prometheus-gitlab-ci-pipelines-exporter
- prometheus-haproxy-exporter
- prometheus-jmx-httpserver
- prometheus-json-exporter
- prometheus-mesos-exporter
- prometheus-nginx-exporter
- prometheus-nginxlog-exporter
- prometheus-node-exporter
- prometheus-openvpn-exporter
- prometheus-process-exporter
- prometheus-rabbitmq-exporter
- prometheus-redis-exporter
- prometheus-smokeping-prober
- prometheus-snmp-exporter
- prometheus-statsd-exporter
- prometheus-varnish-exporter

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 122637` at b3d30fac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built successfully:

- prom2json
- prometheus
- prometheus-artifactory-exporter
- prometheus-aws-s3-exporter
- prometheus-bind-exporter
- prometheus-bird-exporter
- prometheus-blackbox-exporter
- prometheus-collectd-exporter
- prometheus-domain-exporter
- prometheus-gitlab-ci-pipelines-exporter
- prometheus-haproxy-exporter
- prometheus-jmx-httpserver
- prometheus-json-exporter
- prometheus-mesos-exporter
- prometheus-nginx-exporter
- prometheus-nginxlog-exporter
- prometheus-node-exporter
- prometheus-openvpn-exporter
- prometheus-process-exporter
- prometheus-rabbitmq-exporter
- prometheus-redis-exporter
- prometheus-smokeping-prober
- prometheus-snmp-exporter
- prometheus-statsd-exporter
- prometheus-varnish-exporter

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/monitoring/prometheus/jmx-httpserver.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/monitoring/prometheus/jmx-httpserver.nix:10:3:
```
   |
10 |   name = "jmx-prometheus-httpserver-${version}";
   |   ^
```
Near pkgs/servers/monitoring/prometheus/jmx-httpserver.nix:8:10:
```
  |
8 |   inherit version jarName;
  |          ^
```
