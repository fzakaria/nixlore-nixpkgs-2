From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Sat, 09 Dec 2023 13:50:05 +0000
Message-ID: <256324.c1848415550@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1848415550
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to break torch on darwin. I'm not sure what is going on at a first glance, could you please check?
Also, thanks for all your great work in developing the cuda ecosystem!

short log
```
❯ nom-build -A python311Packages.torch --system aarch64-darwin --show-trace
error:
...
       … while evaluating derivation 'python3.11-torch-2.1.1'
         whose name attribute is located at /home/natsukium/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'USE_NCCL' of derivation 'python3.11-torch-2.1.1'

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:276:3:

          275|
          276|   USE_NCCL = setBool (cudaPackages ? nccl);
             |   ^
          277|   USE_SYSTEM_NCCL = setBool useSystemNccl;                  # don't build pytorch's third_party NCCL

       … from call site

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:276:14:

          275|
          276|   USE_NCCL = setBool (cudaPackages ? nccl);
             |              ^
          277|   USE_SYSTEM_NCCL = setBool useSystemNccl;                  # don't build pytorch's third_party NCCL

       … while calling 'setBool'

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:61:13:

           60|
           61|   setBool = v: if v then "1" else "0";
             |             ^
           62|

       … from call site

         at /home/natsukium/nixpkgs/pkgs/top-level/all-packages.nix:7318:21:

         7317|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
         7318|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
             |                     ^
         7319|
...
         at /home/natsukium/nixpkgs/pkgs/development/cuda-modules/flags.nix:136:5:

          135|   getRedistArch =
          136|     nixSystem:
             |     ^
          137|     if nixSystem == "aarch64-linux" then

       error: Unsupported Nix system: aarch64-darwin
```
full log
```
HEAD is now at 8e800ced cudaPackages: move derivations to cuda-modules & support aarch64

 nixpkgs (8e800ce) 
❯ nom-build -A python311Packages.torch --system aarch64-darwin --show-trace
error:
       … while evaluating the attribute 'drvPath'

         at /home/natsukium/nixpkgs/lib/customisation.nix:263:7:

          262|     in commonAttrs // {
          263|       drvPath = assert condition; drv.drvPath;
             |       ^
          264|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /home/natsukium/nixpkgs/lib/customisation.nix:263:7:

          262|     in commonAttrs // {
          263|       drvPath = assert condition; drv.drvPath;
             |       ^
          264|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'python3.11-torch-2.1.1'
         whose name attribute is located at /home/natsukium/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'USE_NCCL' of derivation 'python3.11-torch-2.1.1'

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:276:3:

          275|
          276|   USE_NCCL = setBool (cudaPackages ? nccl);
             |   ^
          277|   USE_SYSTEM_NCCL = setBool useSystemNccl;                  # don't build pytorch's third_party NCCL

       … from call site

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:276:14:

          275|
          276|   USE_NCCL = setBool (cudaPackages ? nccl);
             |              ^
          277|   USE_SYSTEM_NCCL = setBool useSystemNccl;                  # don't build pytorch's third_party NCCL

       … while calling 'setBool'

         at /home/natsukium/nixpkgs/pkgs/development/python-modules/torch/default.nix:61:13:

           60|
           61|   setBool = v: if v then "1" else "0";
             |             ^
           62|

       … from call site

         at /home/natsukium/nixpkgs/pkgs/top-level/all-packages.nix:7318:21:

         7317|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
         7318|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
             |                     ^
         7319|

       … while calling 'recurseIntoAttrs'

         at /home/natsukium/nixpkgs/lib/attrsets.nix:1073:5:

         1072|     # An attribute set to scan for derivations.
         1073|     attrs:
             |     ^
         1074|     attrs // { recurseForDerivations = true; };

       … from call site

         at /home/natsukium/nixpkgs/pkgs/top-level/all-packages.nix:7317:23:

         7316|   cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
         7317|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
             |                       ^
         7318|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;

       … while calling 'callPackageWith'

         at /home/natsukium/nixpkgs/lib/customisation.nix:153:35:

          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let

       … from call site

         at /home/natsukium/nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /home/natsukium/nixpkgs/lib/customisation.nix:96:17:

           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … from call site

         at /home/natsukium/nixpkgs/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while calling anonymous lambda

         at /home/natsukium/nixpkgs/pkgs/top-level/cuda-packages.nix:23:1:

           22| # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
           23| {
             | ^
           24|   callPackage,

       … from call site

         at /home/natsukium/nixpkgs/pkgs/top-level/cuda-packages.nix:114:18:

          113|
          114|   cudaPackages = customisation.makeScope newScope (
             |                  ^
          115|     fixedPoints.extends composedExtension passthruFunction

       … while calling 'makeScope'

         at /home/natsukium/nixpkgs/lib/customisation.nix:317:25:

          316|   */
          317|   makeScope = newScope: f:
             |                         ^
          318|     let self = f self // {

       … from call site

         at /home/natsukium/nixpkgs/lib/customisation.nix:318:16:

          317|   makeScope = newScope: f:
          318|     let self = f self // {
             |                ^
          319|           newScope = scope: newScope (self // scope);

       … while calling 'extends'

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:141:24:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                        ^
          142|

       … from call site

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:141:67:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                                                                   ^
          142|

       … while calling 'composeExtensions'

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /home/natsukium/nixpkgs/lib/fixed-points.nix:150:22:

          149|     f: g: final: prev:
          150|       let fApplied = f final prev;
             |                      ^
          151|           prev' = prev // fApplied;

       … while calling 'extension'

         at /home/natsukium/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:104:12:

          103|   extension =
          104|     final: _:
             |            ^
          105|     let

       … from call site

         at /home/natsukium/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:86:36:

           85|   # newestToOldestSupportedPackage :: List (AttrSet Packages)
           86|   newestToOldestSupportedPackage = lists.reverseList supportedPackages;
             |                                    ^
           87|

       … while calling 'reverseList'

         at /home/natsukium/nixpkgs/lib/lists.nix:509:17:

          508|   */
          509|   reverseList = xs:
             |                 ^
          510|     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;

       … from call site

         at /home/natsukium/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:79:16:

           78|   # Get all of the packages for our given platform.
           79|   redistArch = flags.getRedistArch hostPlatform.system;
             |                ^
           80|

       … while calling 'getRedistArch'

         at /home/natsukium/nixpkgs/pkgs/development/cuda-modules/flags.nix:136:5:

          135|   getRedistArch =
          136|     nixSystem:
             |     ^
          137|     if nixSystem == "aarch64-linux" then

       error: Unsupported Nix system: aarch64-darwin
```
