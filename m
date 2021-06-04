From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-script-exporter: init at 1.2.0
Date: Fri, 04 Jun 2021 21:03:34 +0000
Message-ID: <125573.rc645848461@nixpkgs.nixlore.dev>
In-Reply-To: <125573.patch.3bcf4e31ef70@nixpkgs.nixlore.dev>
References: <125573@nixpkgs.nixlore.dev> <125573.patch.3bcf4e31ef70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125573#discussion_r645848461
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/script.nix b/nixos/modules/services/monitoring/prometheus/exporters/script.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cfg = config.services.prometheus.exporters.script;
> +  configFile = pkgs.writeText "script-exporter.yaml" (builtins.toJSON cfg.settings);
> +in
> +{
> +  port = 9172;
> +  extraOpts = {
> +    settings = mkOption {
> +      type = types.attrs;

I only took a brief look at the manual, but it should be possible to harden the type to use e.g. `attrsOf (listOf (str))` (or maybe `attrsOf (listOf (anything))`
