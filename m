From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Mon, 15 Aug 2022 02:56:47 +0000
Message-ID: <129753.rc945395862@nixpkgs.nixlore.dev>
In-Reply-To: <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev> <129753.patch.3ade72d0ef66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#discussion_r945395862
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/sachet.nix b/nixos/modules/services/monitoring/prometheus/sachet.nix
> @@ -0,0 +1,79 @@
> [...]
> +let
> +  cfg = config.services.prometheus.sachet;
> +  configFile = pkgs.writeText "sachet.yml" (builtins.toJSON cfg.configuration);
> +in
> +{
> +  options = {
> +    services.prometheus.sachet = {
> +      enable = mkEnableOption "Sachet is an SMS alerting tool for the Prometheus Alertmanager";

Same as https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945219385.
