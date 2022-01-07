From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Fri, 07 Jan 2022 01:21:19 +0000
Message-ID: <146770.rc779969710@nixpkgs.nixlore.dev>
In-Reply-To: <146770.rc773612191@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.rc773612191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r779969710
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -87,8 +87,11 @@ let
> [...]
>        auto = builtins.intersectAttrs (lib.functionArgs drv) scope;
>  
> +      # Converts a returned function to a functor attribute set if necessary
> +      ensureAttrs = v: if builtins.isFunction v then { __functor = _: v; } else v;
> +
>        # this wraps the `drv` function to add a `overrideScope` function to the result.
> -      drvScope = allArgs: drv allArgs // {
> +      drvScope = allArgs: ensureAttrs (drv allArgs) // {

I guess we should have documented this feature, since it appears to differ from the top-level `callPackage`:

Here's an example showing what I mean:
```nix
with import <nixpkgs> {};

let
  myPkgExpression = { runCommand, lens }: prefix:
    runCommand "get-lens-version" {} ''
      echo ${prefix} lens version ${lens.version} >> $out
    '';

  myPkg = callPackage myPkg { lens = haskellPackages.lens; };

  myPkgWithArg = myPkg "my prefix";

  myPkgWithOverride = myPkg.override { lens = haskellPackages.lens_5_0_1; };

  myPkgWithArgWithOverride = myPkgWithArg.override { lens = haskellPackages.lens_5_0_1; };

  myPkgWithOverrideWithArg = myPkgWithOverride "my prefix";
in

myPkgWithArgWithOverride
# myPkgWithOverrideWithArg
```
`myPkgExpression` (and myPkg) define a package using `callPackage` similar to our new `hoogle.nix` and `with-packages-wrapper.nix`.

`myPkgWithOverride` and `myPkgWithArgWithOverride` then try to override the `lens` version, both before and after passing the actual `"my prefix"` argument.

With both of these, I get the following error:
```
error: infinite recursion encountered

       at /nix/store/g65b6lh3akdka0z9iji75yl07sb9n2s6-nixos-21.11.334247.573095944e7/nixos/lib/trivial.nix:364:19:

          363|   */
          364|   isFunction = f: builtins.isFunction f ||
             |                   ^
          365|     (f ? __functor && isFunction (f.__functor f));
```
I guess we should have explicitly documented this in `haskellPackages.callPackage` so that users see that `haskellPackages.callPackage` is a little more flexible than the top-level `callPackage`.
