From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Wed, 19 Apr 2023 11:02:32 +0000
Message-ID: <180557.rc1171177518@nixpkgs.nixlore.dev>
In-Reply-To: <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev> <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#discussion_r1171177518
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -7,5 +7,35 @@
> [...]
> +      callOverlay (final: prev: { a = 42; })
> +      => { a = 42 }
> +  */
> +  callOverlay = overlay:
> +    let
> +      newPkgs = overlay newPkgs pkgs // {
> +        pkgs = newPkgs;
> +        callPackage = pkgs.lib.callPackageWith newPkgs;

What about the other package sets like `pkgsStatic` or the cross ones?
As a general rule, overriding can not be added externally like you're attempting here. It needs to be integrated in the original structure because of all the possible recursive definitions. In other words, this needs changes in `top-level/stage.nix` in order to work well.
We haven't even made `pkg.override` work entirely correctly with cross splicing and `overrideAttrs` yet, and this change has a lot in common with a new "pkg.override".
For this functionality to not be another series of bugs like we've had with overriding, we need better support for sub-packagesets in `stage.nix`.
One idea is to make its `nixpkgsFun` overridable, although that might re-evaluate too much. Another is to put all the extra package sets in their own overlay, so that not just `pkgs` but all the package sets are easily modifiable.

Here's the general idea. It probably contains some mistakes, but it conveys the idea better than English.
```nix
let
  # adaptPackageSet :: attrs -> attrs -> attrs
  # adaptPackageSet = pkgs: definition: ...
  #     Internal to stage.nix.
  #     A function that defines how the package set is extended.
  #     - `pkgs`         an already evaluated (or at least shared) instance of the Nixpkgs fixpoint.
  #     - `definition`   a fresh redefinition of the package set according to the rules of e.g. `pkgsLLVM`, `pkgsCross.<x>`, etc.
  otherPackageSets = adaptPackageSet: self: super: {
    pkgsLLVM = adaptPackageSet super.pkgsLLVM (
      # the existing definition
      nixpkgsFun { /* ... */ }
    );
    # pkgsCross etc
    # pkgs?
  };
  callOverlayOverlay = otherPackageSets (super: definition: callOverlay' super);
  callOverlay' = overlay: callOverlay (/* flip ? */ extends callOverlayOverlay overlay); 
  callOverlay = your definition;
in

# toFix = ... [
# ...
  (otherPackageSets (super: definition: definition))
# ...
  (_: _: { callOverlay = callOverlay'; }) # though not sure if this should be separate (and add a somewhat expensive // on pkgs)
# ...
```
`extend` should probably be defined similarly, but ignore the `super` argument of `wrapPackageSet`.

I think there's also a possibility of allowing actual overlays to extend the `otherPackageSets` function, but I'm not sure and that's over-engineering it for the first design step, but it would fix another problem. First priority would be to make something like the above work.
