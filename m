From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:33:52 +0000
Message-ID: <157213.rc796225667@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796225667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -42,33 +35,72 @@ let
> [...]
> +    name = "home-assistant-custom-lovelace-modules";
> +    paths = cfg.customLovelaceModules;
> +  };
> +
> +  # Create parts of the lovelace config that references lovelave modules as resources
> +  customLovelaceModulesResources = {
> +    lovelace.resources = map (card: {
> +      url = "/local/nixos-lovelace-modules/${card.pname}.js?${card.version}";

Wondering if the lovelace module packages should set something like `passthru.entrypoint` that we reference here instead of the `pname`.
