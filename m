From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level.nix: add forbiddenDependenciesRegex option
Date: Thu, 01 Dec 2022 17:56:36 +0000
Message-ID: <203956.rc1037413901@nixpkgs.nixlore.dev>
In-Reply-To: <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
References: <203956@nixpkgs.nixlore.dev> <203956.patch.a34d7b67fd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203956#discussion_r1037413901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -223,6 +223,16 @@ in
>        '';
>      };
>  
> +    system.forbiddenDependenciesRegex = mkOption {
> +      default = "";
> +      example = "-dev$";
> +      type = types.str;

It would be nice to have a regex type with merging.

Something like this, but in a type's `merge` function
https://github.com/cachix/pre-commit-hooks.nix/blob/471c7f1ecace25e39099206431300322632d25c4/modules/pre-commit.nix#L145-L147

Maybe `$empty^` is a better default regex, because it never matches.
