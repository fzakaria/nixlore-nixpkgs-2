From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Tue, 27 Apr 2021 15:42:26 +0000
Message-ID: <120492.rc621337449@nixpkgs.nixlore.dev>
In-Reply-To: <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.patch.ba13dc065269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r621337449
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix b/nixos/modules/services/monitoring/prometheus/exporters/unbound.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  cfg = config.services.prometheus.exporters.unbound;
> +in
> +{
> +  port = 9167;
> +  extraOpts = {
> +    fetchType = mkOption {
> +      type = types.enum [ "shm" "tcp" "uds" ];

Collecting stats via SHM does not seem to be available yet. When configured, the corresponding tokio thread just panics here https://github.com/svartalf/unbound-telemetry/blob/7f1b6d4e9e4b6a3216a78c23df745bcf8fc84021/src/sources/memory/wrappers.rs#L52

I'd prefer to remove "shm" from this enum. Otherwise the `--shm-key` parameter should also be exposed by the module,  ideally with an assertion that a key for the memory segment is specified
