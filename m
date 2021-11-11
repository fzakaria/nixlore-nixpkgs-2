From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.dhallDirectoryToNix: add function to turn a directory of Dhall files into Nix
Date: Thu, 11 Nov 2021 05:49:24 +0000
Message-ID: <144076.c966009223@nixpkgs.nixlore.dev>
In-Reply-To: <144076@nixpkgs.nixlore.dev>
References: <144076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144076#issuecomment-966009223
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now contains all the necessary code I'd like to add.  It should be able to be reviewed.

However, there are two points to watch out for:

- This PR requires a new release of `dhall-nixpkgs` before the new functions added in this PR work.  (Although this PR wouldn't break any of the _existing_ functions/derivations in Nixpkgs if it was merged before a release of `dhall-nixpkgs`.)

    Specifically, `dhallPackageToNix`, `dhallDirectoryToNix`, and `generateDhallDirectoryPackage` won't work until `dhall-nixpkgs` gets the `--fixed-output-derivations` flag.

- The `dhallPackageToNix` and `dhallDirectoryToNix` functions use IFD, so we can't write a test for them that can run on Hydra.

In order to work around these two points, I created a `.nix` file that you can copy to your local Nixpkgs checkout and use to test this PR.

Save this in your local Nixpkgs checkout as `test.nix`:
```nix
let
  overlay = final: prev: {
    # dhall-nixpkgs needs to be overridden because the other attributes
    # in this PR require the `dhall-nixpkgs directory --fixed-output-derivation`
    # flag.
    dhall-nixpkgs = final.haskell.lib.justStaticExecutables (
      final.haskell.lib.overrideCabal final.haskellPackages.dhall-nixpkgs (oldAttrs: {
        src = final.stdenv.mkDerivation {
          name = "dhall-nixpkgs-src";
          src = final.fetchurl {
            # This is the latest commit from
            # https://github.com/dhall-lang/dhall-haskell/pull/2326 as of
            # 2021-11-08.
            url = "https://github.com/dhall-lang/dhall-haskell/archive/3d56794eef338962d623b55521a427cc58de88bb.tar.gz";
            sha256 = "sha256-0E6+bQV6hShHL3JmtjvSo4rGmpUFm00Jmr66csJ4bGA=";
          };
          # This derivation is a hacky way to get only the `dhall-nixpkgs/`
          # directory from the above archive.  I imagine there is probably
          # a better way to do this...
          installPhase = ''
            cp -r ./dhall-nixpkgs $out/
          '';
        };
        # some new libs have been added in this PR
        editedCabalFile = null;
        executableHaskellDepends = oldAttrs.executableHaskellDepends ++ [ final.haskellPackages.memory ];
      })
    );

    # This is just a repo of Dhall files that are used as an example
    # in the following attributes.
    #
    # You may be interested in seeing what the `mydhallfile.dhall`
    # file from this Dhall repo evaluates to, since it is used in all
    # the following examples:
    #
    # $ nix-shell -I nixpkgs=./. -p dhall --run 'dhall <<< https://raw.githubusercontent.com/cdepillabout/example-dhall-nix/e6a675c72ecd4dd23d254a02aea8181fe875747f/mydhallfile.dhall'
    # ["BILLBILLbillbill", "JANEJANEjanejane", "TESTTESTtesttest", "TESTTESTtesttest", "TESTTESTtesttest"]
    myRawDhallRepo = final.fetchFromGitHub {
      owner = "cdepillabout";
      repo = "example-dhall-nix";
      rev = "e6a675c72ecd4dd23d254a02aea8181fe875747f";
      sha256 = "sha256-c/EZq76s/+hmLkaeJWKqgh2KrHuJRYI6kWry0E0YQ6s=";
    };

    # This tests that `dhallPackages.generateDhallDirectoryPackage` is working.
    # This is actually the same as `tests.dhall.generateDhallDirectoryPackage`,
    # but it has been redefined here to make it easier to work with, and to make
    # this file more understandable.
    #
    # Note that `dhallPackages.generateDhallDirectoryPackage` produces a Nix file
    # that calls `dhallPackages.buildDhallDirectoryPackage` on
    # `myRawDhallRepo`.
    #
    # You can verify the produced Nix file with the following commands:
    #
    # $ nix-build ./test.nix -A myGeneratedTestDhallPackage
    # $ cat ./result
    myGeneratedTestDhallPackage = final.dhallPackages.generateDhallDirectoryPackage {
      src = final.myRawDhallRepo;
      file = "mydhallfile.dhall";
    };

    # This just builds the Nix file produced from `myGeneratedTestDhallPackage`.
    #
    # Building `myGeneratedTestDhallPackage` produces a standard Nixpkgs Dhall
    # package (so it just contains a `binary.dhall` file and `.cache/`
    # directory).
    #
    # You can confirm this with the following command:
    #
    # $ nix-build ./test.nix -A myTestDhallPackage
    # $ ls ./result/
    myTestDhallPackage = final.dhallPackages.callPackage final.myGeneratedTestDhallPackage {};

    # This tests the `dhallPackageToNix` function added in this PR.
    # `dhallPackageToNix` converts a Nixpkgs Dhall package into Nix
    # code.
    #
    # You can confirm this with the following command (using nix-2.4):
    #
    # $ nix eval -f ./test.nix myTestNixDhallPackage
    # [ "BILLBILLbillbill" "JANEJANEjanejane" "TESTTESTtesttest" "TESTTESTtesttest" "TESTTESTtesttest" ]
    myTestNixDhallPackage = final.dhallPackageToNix final.myTestDhallPackage;

    # This tests the `dhallDirectoryToNix` that was added in this PR.
    # `dhallDirectoryToNix` is similar to `dhallPackageToNix`, but takes
    # a directory of Dhall files as input, instead of a fully-built
    # Nixpkgs Dhall package.
    #
    # `dhallDirectoryToNix` is effectively a small wrapper around
    # `dhallPackages.generateDhallDirectoryPackage` and `dhallPackageToNix.
    #
    # You can confirm this works with the following command (using nix-2.4):
    #
    # $ nix eval -f ./test.nix myTestNixDhallDirectoryPackage
    # [ "BILLBILLbillbill" "JANEJANEjanejane" "TESTTESTtesttest" "TESTTESTtesttest" "TESTTESTtesttest" ]
    myTestNixDhallDirectoryPackage = final.dhallDirectoryToNix {
      src = final.myRawDhallRepo;
      file = "mydhallfile.dhall";
    };
  };

in

import ./. { overlays = [ overlay ]; }
```
Test the `generateDhallDirectoryPackage` function that has been added in this PR:
```console
$ nix-build ./test.nix -A tests.dhall.generateDhallDirectoryPackage
$ cat ./result
```
Test that building this Nix Dhall Package actually works:
```console
$ nix-build ./test.nix -A myTestDhallPackage
$ ls ./result/
```
Test that the `dhallPackageToNix` function (added in this PR) can successfully turn the above Nix Dhall Package into Nix code:
```console
$ nix eval -f ./test.nix myTestNixDhallPackage
[ "BILLBILLbillbill" "JANEJANEjanejane" "TESTTESTtesttest" "TESTTESTtesttest" "TESTTESTtesttest" ]
```
Test that the `dhallDirectoryToNix` function (added in this PR) is able to perform all the above steps at once:
```console
$ nix eval -f ./test.nix myTestNixDhallDirectoryPackage
[ "BILLBILLbillbill" "JANEJANEjanejane" "TESTTESTtesttest" "TESTTESTtesttest" "TESTTESTtesttest" ]
```
See the comments in the above `test.nix` for a more in-depth explanation of each of these attributes.
