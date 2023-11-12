From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Sun, 12 Nov 2023 18:29:54 +0000
Message-ID: <160346.rc1390459675@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.f30192ae6ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1390459675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -408,9 +460,35 @@ in {
>            rm -f "${cfg.configDir}/ui-lovelace.yaml"
>            ln -s /etc/home-assistant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
>          '';
> +        copyCustomLovelaceModules = if cfg.customLovelaceModules != [] then ''
> +          mkdir -p "${cfg.configDir}/www"
> +          ln -fns ${customLovelaceModulesDir} "${cfg.configDir}/www/nixos-lovelace-modules"
> +        '' else ''
> +          rm -f "${cfg.configDir}/www/nixos-lovelace-modules"

Great that we clean up after ourselves if things get unconfigured 👍🏼
