From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Tue, 30 Aug 2022 22:07:42 +0000
Message-ID: <188754.rc958969546@nixpkgs.nixlore.dev>
In-Reply-To: <188754.rc958885215@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.rc958885215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r958969546
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
> @@ -0,0 +1,54 @@
> [...]
> +        ${pkgs.prometheus-ipmi-exporter}/bin/ipmi_exporter \
> +          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} '' +
> +        (optionalString (checkedWebConfigFile != null) '' --web.config.file ${escapeShellArg checkedWebConfigFile} '') +
> +        (optionalString (checkedConfigFile != null) '' --config.file ${escapeShellArg checkedConfigFile} '') + '' \
> +        ${concatStringsSep " \\\n  " cfg.extraFlags}
> +      '';
> +
> +      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

I found it in code: https://github.com/prometheus-community/ipmi_exporter/blob/bb59b211ee3fe27d3327cc31a5441fa24bb6cb1b/main.go#L121
