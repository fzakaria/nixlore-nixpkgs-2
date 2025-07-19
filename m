From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Sat, 19 Jul 2025 02:00:32 +0000
Message-ID: <254790.rc2217093491@nixpkgs.nixlore.dev>
In-Reply-To: <254790.rc1323465281@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.rc1323465281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r2217093491
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -710,6 +710,23 @@ rec {
> [...]
> +    # submodules need an option with a type str which is used to find the corresponding type
> +    taggedSubmodules =
> +      { types
> +      , specialArgs ? {}
> +      }: mkOptionType rec {
> +      name = "taggedSubmodules";
> +      description = "one of ${concatStringsSep "," (attrNames types)}";
> +      check = x: if x ? type then types.${x.type}.check x else throw "No type option set in:\n${lib.generators.toPretty {} x}";

Thanks for the detailed explanation. I need to define values that confirm to `taggedSubmodule` with type checking. I simply copied the implement to be able to use it right now and encountered [this error mentioned by Ma27](https://github.com/NixOS/nixpkgs/pull/254790/files#r1358073458). I understand what `evalModules` does, just need to figure out how to solve it by sticking `evalModules` at the right place.
