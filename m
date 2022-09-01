From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Thu, 01 Sep 2022 13:27:32 +0000
Message-ID: <188754.rc960654946@nixpkgs.nixlore.dev>
In-Reply-To: <188754.rc960324266@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.rc960324266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r960654946
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -0,0 +1,42 @@
> [...]
> +    serviceConfig = {
> +      ExecStart = ''
> +        ${pkgs.prometheus-ipmi-exporter}/bin/ipmi_exporter \
> +          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} '' +
> +        (optionalString (cfg.webConfigFile != null) '' --web.config.file ${escapeShellArg cfg.webConfigFile} '') +
> +        (optionalString (cfg.configFile != null) '' --config.file ${escapeShellArg cfg.configFile} '') + '' \
> +        ${concatStringsSep " \\\n  " cfg.extraFlags}
> +      '';

Yeah this is so much nicer, thanks. Someone should go through other prometheus exporters and clean them up - I was using them as examples.
