From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 07 Dec 2024 17:54:21 +0000
Message-ID: <234651.c2525260937@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2525260937
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When working on #359641, I realized the necessity of `removeAttrs` when implementing compatibility layers. Even `stdenv.mkDerivation` removes some arguments before passing the rest down to `builtins.derivation`. Forcing all the arguments to pass down to `stdenv.mkDerivation` is not always feasible, and we should provide a unified interface for situations with/without removed arguments.

Besides, switching to the simple `overrideAttrs`-based implementation not only requires the current build helper implementation to pass all the arguments down to the base build helper (`mkDerivationBase`); it also requires `mkDerivationBase` and all the underlying build helpers to pass arguments all the way down to `stdenv.mkDerivation` without removal. Even though this is not of concern, as `mkDerivationBase` is usually `stdenv.mkDerivation`, the `overrideAttrs`-based implementation seems less reliable.

As @jian-lin points out in https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1693925073, the overriding order is reversed between the two implementations:
1.  For conventional build helper definitions and the current `adaptMkDerivation`, it goes like this:
    package definition arguments -> new build helper -> base build helper -> ... -> `stdenv.mkDerivation` -> `builtins.derivation`.
1.  For `overrideAttrs`-based implementation and the current `extendMkDerivation`, it goes like this:
    package definition arguments -> stdenv.mkDerivation -> ... -> base build helper -> new build helper -> `builtins.derivation`.

Maybe we should implement a helper function with an interface similar to `extendMkDerivation` but an implementation behaving like `adaptMkDerivaiton`. The implementation would look like

```nix
{
  extendMkDerivation =
    let
      extendWithRemoval =
        names: g: f: final:
        let
          prev = f final;
        in
        (removeAttrs prev names) // g final prev;
    in
    {
      removedAttrNames ? [ ],
      ...
    }:
    mkDerivationBase: update: fpArgs:
    mkDerivationBase (extendWithRemoval removedAttrNames update (lib.toFunction fpArgs));
```

and the definition of a new build helper `mkLocalDerivation` would look like:
```nix
{
  lib,
  stdenv,
}:
lib.extendMkDerivation
  {
    removeAttrNames = [ "specialArg" ];
  }
  stdenv.mkDerivation
  (
    finalAttrs:
    {
      preferLocalBuild ? true,
      allowSubstitutes ? false,
      specialArg ? (_: false),
    }@args:
    {
      inherit
        preferLocalBuild
        allowSubstitutes
        ;
      passthru = args.passthru or { } // {
        inherit specialArg;
      };
    }
  )
```
