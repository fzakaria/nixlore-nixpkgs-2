From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Tue, 30 Aug 2022 20:09:49 +0000
Message-ID: <188754.rc958885215@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r958885215
X-GitHub-Login: azahi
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

Are you sure this works? I can't find any mention of this in the repo.
