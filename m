From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Thu, 01 Sep 2022 07:44:36 +0000
Message-ID: <188754.rc960324266@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.866d9772120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r960324266
X-GitHub-Login: azahi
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

Can you do something like [this](https://github.com/NixOS/nixpkgs/blob/157111fe56e266928b46d88d3c14e7b9a2624385/nixos/modules/services/security/endlessh-go.nix#L86-L95) here instead? It would look much more readable.
