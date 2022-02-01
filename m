From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:20:44 +0000
Message-ID: <157213.rc796221794@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796221794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -42,33 +35,72 @@ let
> [...]
> +  extraComponentsFile = format.generate "extraComponents.yaml" extraComponents;
>  
> -  package = if (cfg.autoExtraComponents && cfg.config != null)
> -    then (cfg.package.override { inherit extraComponents; })
> +  # Final list of extra packages passed into the package, that also includes custom
> +  # component dependencies
> +  extraPackages = cfg.extraPackages
> +    ++ map (component: component.dependencies or []) cfg.customComponents;

We somehow need to propagate python dependencies that custom components have into the final home-assistant package. The silly idea is to define `passthru.dependencies`, wondering if there is a more established way of handling these kinds of relationships in nixpkgs.

This is sitill untested, as there is no custom component packaged yet, that would require that.
