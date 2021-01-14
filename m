From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Thu, 14 Jan 2021 12:19:10 +0000
Message-ID: <108947.rc557354810@nixpkgs.nixlore.dev>
In-Reply-To: <108947.rc556848481@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.rc556848481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r557354810
X-GitHub-Login: kevingriffin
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

I suppose I could get fancy and try to `basename` the provided path, but that might make the code needlessly hard to read. I'll add an argument.
