From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 06 Oct 2023 02:47:11 +0000
Message-ID: <256324.c1749911059@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1749911059
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yannham @SomeoneSerge if you could figure out why the latest commit (c0bad78670402576aee2a0fe6b6b2502196c0547) gives an infinite recursion error when trying to evaluate any member of `cudaPackages` when this line is present:

https://github.com/NixOS/nixpkgs/blob/c0bad78670402576aee2a0fe6b6b2502196c0547/pkgs/top-level/cuda-packages.nix#L94

and is fine when it is commented out, that'd be much appreciated.

From what I've seen in the CLI, it seems like the issue has to do with the CUDNN extensions use of the `flags` attribute.

Here's just trying to evaluate the entire `cudaPackages` attribute set in the REPL:
```console
$ nix repl --impure . --show-trace
Welcome to Nix 2.18.1. Type :? for help.

Loading installable 'git+file:///home/connorbaker/nixpkgs#'...
Added 5 variables.
nix-repl> legacyPackages.x86_64-linux.cudaPackages                    
error:
       … while evaluating the attribute 'x86_64-linux.cudaPackages'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/all-packages.nix:7281:3:

         7280|   # such cuDNN release as of 2023-01-10.
         7281|   cudaPackages = cudaPackages_11;
             |   ^
         7282|

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/all-packages.nix:7271:23:

         7270|   cudaPackages_11_7 = recurseIntoAttrs (callPackage ./cuda-packages.nix { cudaVersion = "11.7"; });
         7271|   cudaPackages_11_8 = recurseIntoAttrs (callPackage ./cuda-packages.nix { cudaVersion = "11.8"; });
             |                       ^
         7272|   cudaPackages_11 = cudaPackages_11_8;

       … while calling 'recurseIntoAttrs'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/attrsets.nix:1018:5:

         1017|     # An attribute set to scan for derivations.
         1018|     attrs:
             |     ^
         1019|     attrs // { recurseForDerivations = true; };

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/all-packages.nix:7271:41:

         7270|   cudaPackages_11_7 = recurseIntoAttrs (callPackage ./cuda-packages.nix { cudaVersion = "11.7"; });
         7271|   cudaPackages_11_8 = recurseIntoAttrs (callPackage ./cuda-packages.nix { cudaVersion = "11.8"; });
             |                                         ^
         7272|   cudaPackages_11 = cudaPackages_11_8;

       … while calling 'callPackageWith'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:122:35:

          121|   */
          122|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          123|     let

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:173:34:

          172|
          173|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |                                  ^
          174|

       … while calling 'makeOverridable'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:72:24:

           71|   */
           72|   makeOverridable = f: origArgs:
             |                        ^
           73|     let

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:74:16:

           73|     let
           74|       result = f origArgs;
             |                ^
           75|

       … while calling anonymous lambda

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/cuda-packages.nix:1:1:

            1| {
             | ^
            2|   config,

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/cuda-packages.nix:101:18:

          100|
          101|   cudaPackages = customisation.makeScope newScope (fixedPoints.extends composedExtension passthruFunction);
             |                  ^
          102| in

       … while calling 'makeScope'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:268:25:

          267|      which can form the parent scope for later package sets. */
          268|   makeScope = newScope: f:
             |                         ^
          269|     let self = f self // {

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/customisation.nix:269:16:

          268|   makeScope = newScope: f:
          269|     let self = f self // {
             |                ^
          270|           newScope = scope: newScope (self // scope);

       … while calling 'extends'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:91:24:

           90|   */
           91|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                        ^
           92|

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:91:67:

           90|   */
           91|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                                                                   ^
           92|

       … while calling 'composeExtensions'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:99:18:

           98|   composeExtensions =
           99|     f: g: final: prev:
             |                  ^
          100|       let fApplied = f final prev;

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:102:22:

          101|           prev' = prev // fApplied;
          102|       in fApplied // g final prev';
             |                      ^
          103|

       … while calling 'composeExtensions'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:99:18:

           98|   composeExtensions =
           99|     f: g: final: prev:
             |                  ^
          100|       let fApplied = f final prev;

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:102:22:

          101|           prev' = prev // fApplied;
          102|       in fApplied // g final prev';
             |                      ^
          103|

       … while calling 'composeExtensions'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:99:18:

           98|   composeExtensions =
           99|     f: g: final: prev:
             |                  ^
          100|       let fApplied = f final prev;

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:102:22:

          101|           prev' = prev // fApplied;
          102|       in fApplied // g final prev';
             |                      ^
          103|

       … while calling 'composeExtensions'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:99:18:

           98|   composeExtensions =
           99|     f: g: final: prev:
             |                  ^
          100|       let fApplied = f final prev;

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/fixed-points.nix:100:22:

           99|     f: g: final: prev:
          100|       let fApplied = f final prev;
             |                      ^
          101|           prev' = prev // fApplied;

       … while calling anonymous lambda

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/development/cuda-modules/cudnn/extension.nix:3:8:

            2| # https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-880/support-matrix/index.html
            3| final: prev: let
             |        ^
            4|   inherit (final) callPackage;

       … from call site

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/development/cuda-modules/cudnn/extension.nix:43:33:

           42|   # newestToOldestCudnnPackages :: List (AttrSet Packages)
           43|   newestToOldestCudnnPackages = lists.reverseList cudnnPackages;
             |                                 ^
           44|

       … while calling 'reverseList'

         at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/lib/lists.nix:510:17:

          509|   */
          510|   reverseList = xs:
             |                 ^
          511|     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;

       error: infinite recursion encountered

       at /nix/store/hpalq6ph2zy2hxx5s1n1mkj7gbky6crn-source/pkgs/top-level/cuda-packages.nix:47:13:

           46|     nvccCompatibilities = builtins.import ../development/cuda-modules/nvccCompatibilities.nix;
           47|     flags = final.callPackage ../development/cuda-modules/flags.nix {};
             |             ^
           48|

```
