From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Fri, 30 Sep 2022 22:48:32 +0000
Message-ID: <193296.c1264111113@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1264111113
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I finally understand the interaction between both options:

- `available` forces the evaluation of `checkMeta`, and if `checkMetaRecursively` then recursively for all dependencies
- `checkMeta` forces the evaluation of `available` in order to check its type
- There are packages like `libsysprof-capture` which have the following line `meta = sysprof.meta // {`. With the usual laziness this is not a problem, but the recursive forcing of attributes results in an infinite recursion:
  - libsysprof-capture.meta requires libsysprof.meta
  - libsysprof.meta.available (forced through `checkMeta`) goes through all dependences (because of `checkMetaRecursive`), including `libsysprof-capture`
  - Infinite recursion on `libsysprof-capture.meta`
- There is no good way to forbid such recursive trickeries in nixpkgs, therefore `checkMeta` and `checkMetaRecursively` are mutually incompatible.

However, it is possible to build a custom check that does the same recursive decent externally:
```nix
with (import <nixpkgs> { config = { checkMetaRecursively = false; checkMeta = true; }; });
let
  mapFun = attrs: {
    key = builtins.toString (
      if attrs == null then
        "<null>"
      else if builtins.isPath attrs then
        attrs
      else
        attrs.drvPath);
    drv = attrs;
    available = if attrs == null || builtins.isPath attrs then true else attrs.meta.available;
  };
  result = builtins.genericClosure {
    startSet = [
      # Put your inputs here
      # having multiple inputs is more efficient than calling `genericClosure` multiple times with a single argument. You can also call with a single derivation that has all your inputs as dependencies
      (mapFun sysprof)
      (mapFun chromium)
      (mapFun texlive.combined.scheme-full)
    ];
    operator = { key, drv, available }: let
      references = drv.nativeBuildInputs or [] ++ drv.buildInputs or [] ++ drv.propagatedNativeBuildInputs or [] ++ drv.propagatedBuildInputs or [];
    in
      builtins.map mapFun references;
  };
in
  lib.pipe result [
    (builtins.map ({available, ...}: available))
    (builtins.foldl' (a: b: a && b) true)
  ]
```
Please let me know if this suits your use case.
