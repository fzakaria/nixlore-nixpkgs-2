From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Thu, 21 Sep 2023 10:40:19 +0000
Message-ID: <223064.rc1332854590@nixpkgs.nixlore.dev>
In-Reply-To: <223064.rc1148391416@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev> <223064.rc1148391416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#discussion_r1332854590
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -466,7 +466,11 @@ rec {
> [...]
>        check = x: isDerivation x || isStorePath x;
>        merge = loc: defs:
> -        let res = mergeOneOption loc defs;
> +        # See https://github.com/NixOS/nixpkgs/issues/222753 for design details.
> +        # Reconcile packages using `outPath` equality
> +        # `meta` attribute is ignored as it is not supposed
> +        # to have any role in the actual contents of the derivation.
> +        let res = mergeEqualOption loc (map (def: def.outPath) defs);

This does not work for me, `def` is not the actual derivation, it's an attrset with attributes `file` and `value`, so we'd need to look at `def.value.outPath`.

The bigger issue though, is that mapping `def.value` to the `outPath` changes the value that we get from the option in the module system, we would get a string (the `outPath`), instead of the actual derivation that was assigned.

I think we could solve this by introducing something like `mergeEqualOptionBy` that takes a function to project the values before comparing them, something like

```nix
  mergeEqualOptionBy = project: loc: defs:
    if defs == [] then abort "This case should never happen."
    # Return early if we only have one element
    # This also makes it work for functions, because the foldl' below would try
    # to compare the first element with itself, which is false for functions
    else if length defs == 1 then (head defs).value
    else (foldl' (first: def:
      if  (project def.value) != (project first.value) then
        throw "The option `${showOption loc}' has conflicting definition values:${showDefs [ first def ]}\n${prioritySuggestion}"
      else
        first) (head defs) (tail defs)).value;

```

and then we can redefine `mergeEqualOption` as `mergeEqualOptionBy lib.id`.
