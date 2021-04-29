From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Thu, 29 Apr 2021 03:58:20 +0000
Message-ID: <120492.rc622717237@nixpkgs.nixlore.dev>
In-Reply-To: <120492.rc621337449@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.rc621337449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r622717237
X-GitHub-Login: SuperSandro2000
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

> I'd prefer to remove "shm" from this enum. Otherwise the --shm-key parameter should also be exposed by the module, ideally with an assertion that a key for the memory segment is specified

Makes sense. Removed for now.

> Hmm, I see that there are also parameters missing from the module for tcp mode, which are as essential for successful startup as --control-interface is for uds mode.

Renamed that option so that it can be reused.
