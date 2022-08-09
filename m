From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Tue, 09 Aug 2022 21:16:55 +0000
Message-ID: <185827.rc941811337@nixpkgs.nixlore.dev>
In-Reply-To: <185827.rc941752973@nixpkgs.nixlore.dev>
References: <185827@nixpkgs.nixlore.dev> <185827.rc941752973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827#discussion_r941811337
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -782,11 +783,22 @@ rec {
> [...]
> +
> +    # internal, unstable interface, only used locally
> +    _mergedValueWithContext = parentTypeName:
>        if isDefined then
>          if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
>          else let allInvalid = filter (def: ! type.check def.value) defsFinal;
> -        in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
> +        in if parentTypeName == "listOf" && type.name != "functionTo" && any (def: isFunction def.value) defsFinal

Note that in the current implementation `mergedValue` just calls `_mergedValueWithContext` underneath, so there's no repetition.

Regarding checking for function types, how about just not doing that. Let's just always throw this extra hint when there's a function element that didn't match the type. If the type is `functionTo` this can't happen anyways (since `check` is just `isFunction`). The only case where this is a bit misleading is when you have another custom function type whose check does some `functionArgs` processing or so. But even then, the hint could still be relevant, e.g. see this hypothetical code:

```nix
{ lib, pkgs, ... }: {
  options.fetchers = lib.mkOption {
    type = lib.types.addCheck
      (lib.types.functionTo lib.types.package)
      (f: lib.functionArgs f ? sha256);
  };
  fetchers = with pkgs; [
    fetchurl.override (old: { cacert = null; })    
    fetchzip
  ];
}
```

This shows how when there's a type mismatch for a function definition, we can't differentiate between whether the function is meant to be applied, or whether a wrongly-typed function was passed.
