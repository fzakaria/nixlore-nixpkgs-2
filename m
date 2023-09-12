From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 19:25:28 +0000
Message-ID: <254790.rc1323467369@nixpkgs.nixlore.dev>
In-Reply-To: <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r1323467369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -710,6 +710,23 @@ rec {
> [...]
> +      name = "taggedSubmodules";
> +      description = "one of ${concatStringsSep "," (attrNames types)}";
> +      check = x: if x ? type then types.${x.type}.check x else throw "No type option set in:\n${lib.generators.toPretty {} x}";
> +      merge = loc: foldl'
> +        (res: def: types.${def.value.type}.merge loc [
> +          (lib.recursiveUpdate { value._module.args = specialArgs; } def)
> +        ])
> +        { };

Same solution as in `check` should be used to get the type here.
