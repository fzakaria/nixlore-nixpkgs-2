From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Wed, 13 Jan 2021 21:31:35 +0000
Message-ID: <108947.rc556848481@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r556848481
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -13,6 +13,27 @@ let
> [...]
> +    ''
> +      set fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish-foreign-env/functions $fish_function_path
> +      fenv source ${path} > /dev/null
> +      set -e fish_function_path[1]
> +    '';
> +
> +  babelfishTranslate = path:
> +    pkgs.runCommand "set-environment.fish" {

The name `set-environment.fish` should probably be changed to something else, since it's not only used on `set-environment.fish`. Could add another arg for the name.
