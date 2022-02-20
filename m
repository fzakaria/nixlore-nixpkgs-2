From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 20 Feb 2022 19:54:31 +0000
Message-ID: <160346.rc810675990@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc810660526@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc810660526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r810675990
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -388,9 +446,24 @@ in {
>            rm -f "${cfg.configDir}/ui-lovelace.yaml"
>            ln -s ${lovelaceConfigFile} "${cfg.configDir}/ui-lovelace.yaml"
>          '';
> +        copyCustomLovelaceModules = if cfg.customLoveLaceModules != [] then ''
> +          mkdir -p "${cfg.configDir}/www"
> +          ln -sf ${customLovelaceModulesDir} "${cfg.configDir}/www/nixos-lovelace-modules"
> +        '' else ''
> +          rm "${cfg.configDir}/www/nixos-lovelace-modules"

But will it always exist?
