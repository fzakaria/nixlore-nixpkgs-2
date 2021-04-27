From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Prometheus unbound exporter
Date: Tue, 27 Apr 2021 16:26:16 +0000
Message-ID: <120492.rc621386250@nixpkgs.nixlore.dev>
In-Reply-To: <120492.rc621337449@nixpkgs.nixlore.dev>
References: <120492@nixpkgs.nixlore.dev> <120492.rc621337449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120492#discussion_r621386250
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

Hmm, I see that there are also parameters missing from the module for `tcp` mode, which are as essential for successful startup as `--control-interface` is for `uds` mode.
At least `--shm-key` defaults to 11777.
