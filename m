From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Fri, 18 Jul 2025 14:34:42 +0000
Message-ID: <254790.rc2216201647@nixpkgs.nixlore.dev>
In-Reply-To: <254790.rc1323465281@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.rc1323465281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r2216201647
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

nvm. I think I have figured out. `evalModules` should be called in `merge`. `check` should simply check if it's an attrset
