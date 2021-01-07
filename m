From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 15:08:50 +0000
Message-ID: <108562.rc553386438@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552655272@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552655272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553386438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +in rec {
> +
> +  control = callPackage ../development/octave-modules/control {
> +    gfortran = gfortran;
> +    autoreconfHook = autoreconfHook;
> +    lapack = lapack;
> +    blas = blas;

> I'm sorry, but I'm not quite sure how that commit show-cases what you mean.
> Would you mind explaining the general idea for me? I understand why having a different `gfortran` would be bad, but I'm not sure why manually specifying that `gfortran` is needed for that package is particularly "bad".

The idea is, that if in the future there will be a new octave package added, the person adding it won't have to take care of all of these deps safety issues - that the dependency the octave package will use exactly the same deps (if needed) that octave uses - those that are available in it's passthru. A user adding a new package should do nothing besides `callPackage <file.nix> { };` and whatever deps they wish to use there will be used thanks to the prior definition of `callPackage`.

That commit by `@FRidh` demonstrates how to solve this:

https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-749709846

And essentially it sums up to using `lib.makeScope` instead of `lib.newScope`. I wasn't accurate when I gave the example of `gfortran`, as for this dep specifically we can put it in the scope of `callPackage` even with `newScope` if you do:
```nix
let
  callPackage = lib.newScope {
    # Other deps...
    inherit (octave) gfortran;
  };
in {
  pkg1 = callPackage file.nix { };
  # ...
}
```
But I think we should use `makeScope` never the less, to avoid having to specify deps in usages of `callPackage` as I (hopefully in an understandable manner) explained in https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-749709846 .
