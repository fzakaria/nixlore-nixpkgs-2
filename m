From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:30:32 +0000
Message-ID: <157213.rc796224645@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796224645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -251,6 +434,14 @@ in {
> [...]
>          rm -f "${cfg.configDir}/ui-lovelace.yaml"
>          ln -s ${lovelaceConfigFile} "${cfg.configDir}/ui-lovelace.yaml"
> +      '') + (if (cfg.customLovelaceModules != []) then ''
> +        ln -s ${customLovelaceModulesDir} "${cfg.configDir}/www/nixos-lovelace-modules"
> +      '' else ''
> +        rm "${cfg.configDir}/www/nixos-lovelace-modules"
> +      '') + (if cfg.customComponents != [] then ''
> +        ln -sf "${customComponentsDir}" "${cfg.configDir}/custom_components"

With linking `pkgs.buildEnv` here, the module is the only authority who can manage custom_components. A patch would be needed to create another custom_components directory, so we could offer a mixed mode. I don't plan on writing one, but anyone feel free to propose one.
