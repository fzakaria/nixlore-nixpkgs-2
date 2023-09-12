From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Tue, 12 Sep 2023 19:23:13 +0000
Message-ID: <254790.rc1323465281@nixpkgs.nixlore.dev>
In-Reply-To: <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev> <254790.patch.eb312d499ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#discussion_r1323465281
X-GitHub-Login: roberth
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

`check` should return a bool, as it's used by `either` to do rudimentary but lazy type checks.

Assuming we keep the syntax as `{ type = "gpt"; partitions = ...; }`, this should do an `evalModules` to get `type` option value, with something like `freeformType = lazyAttrsOf raw;` to ignore the other options. Alternatively we could handle the module arguments in a custom manner if that leads to better error messages.
