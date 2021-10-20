From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable parallel builds by default (at least `enableParallelBuilding = true`)
Date: Wed, 20 Oct 2021 11:14:53 +0000
Message-ID: <142338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142338
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep stumbling on packages that use sequential build for seemingly no reason:
- coreutils: https://github.com/NixOS/nixpkgs/pull/142026
- rtorrent: https://github.com/NixOS/nixpkgs/pull/142318
- gawk
- <add more prominent examples here>

On big parallel machines you can interactively notice which ones do not enable parallel builds and take more than a few seconds to build (especially during bootstrap).

Let's enable parallel builds by default and disable parallelism of select packages that break.

Many build systems already enable parallel builds. To name a few:
- dotent
- ocaml
- go
- haskell

About 1300 packages set `enableParallelBuilding = true;`.

PoC implementation for `stdenv` + `make` packages:
```
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -60,6 +60,8 @@ in
     (stdenv.hostPlatform != stdenv.buildPlatform)
     [ "build" "host" ]

+, enableParallelBuilding ? true
+
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # Check phase
 , doCheck ? config.doCheckByDefault or false
@@ -310,7 +312,8 @@ else let
           llvm-config = 'llvm-config-native'
         '';
       in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
-    } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
+    } // lib.optionalAttrs enableParallelBuilding {
+      inherit enableParallelBuilding;
       enableParallelChecking = attrs.enableParallelChecking or true;
     } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
       NIX_HARDENING_ENABLE = enabledHardeningOptions;
```
Example run of this PoC on set of packages from my NixOS desktop reveals at least ~20 failures (of 2100 packages), ~1% of failures. For all of `nixpkgs` if we extrapolate to 40000 packages that should be about 400 failures (very rough estimate). Does not sound too bad, but needs a hydra run to get most of them before the default flip.

Some examples (to be fixed / worked around).

- cramfsswap: https://github.com/NixOS/nixpkgs/pull/142478
- discount: https://github.com/NixOS/nixpkgs/pull/142491
- cdparanoiaIII: https://github.com/NixOS/nixpkgs/pull/142554
- libomxil-bellagio: https://github.com/NixOS/nixpkgs/pull/142386
- adns: https://github.com/NixOS/nixpkgs/pull/142549
- portaudio: https://github.com/NixOS/nixpkgs/pull/142385
- vde2: https://github.com/NixOS/nixpkgs/pull/142384
- ocaml: https://github.com/NixOS/nixpkgs/pull/142723
- gnome2.ORBit2: https://github.com/NixOS/nixpkgs/pull/142605
- perlPackages.X11XCB: https://github.com/NixOS/nixpkgs/pull/142642
- dmraid: https://github.com/NixOS/nixpkgs/pull/142381
- directfb: https://github.com/NixOS/nixpkgs/pull/142646
- pth: https://github.com/NixOS/nixpkgs/pull/142558
- openjdk: https://github.com/NixOS/nixpkgs/pull/142745
- libb64: https://github.com/NixOS/nixpkgs/pull/142770
- m17n_lib: https://github.com/NixOS/nixpkgs/pull/142777
- xalanc: https://github.com/NixOS/nixpkgs/pull/142780
- ion3: https://github.com/NixOS/nixpkgs/pull/142834
- espeak-ng: https://github.com/NixOS/nixpkgs/pull/142900
- dhcp: https://github.com/NixOS/nixpkgs/pull/143225
- judy: https://github.com/NixOS/nixpkgs/pull/143233
- clisp: https://github.com/NixOS/nixpkgs/pull/144980
- cloog: https://github.com/NixOS/nixpkgs/pull/144989
- ~~xfce.garcon:~~ fails occasionally regardless of build parallelism: https://github.com/NixOS/nixpkgs/pull/144998
- jade: https://github.com/NixOS/nixpkgs/pull/151927
- gengetopt: https://github.com/NixOS/nixpkgs/pull/146596
- most: https://github.com/NixOS/nixpkgs/pull/144382
- dev86: https://github.com/NixOS/nixpkgs/pull/145797
- afterstep: https://github.com/NixOS/nixpkgs/pull/148748
- gsl_1: https://github.com/NixOS/nixpkgs/pull/147591
- screen: https://github.com/NixOS/nixpkgs/pull/147990
- re2: https://github.com/NixOS/nixpkgs/pull/147991
- dozenal: https://github.com/NixOS/nixpkgs/pull/148110
- cdk: https://github.com/NixOS/nixpkgs/pull/150227
- tomboy: https://github.com/NixOS/nixpkgs/pull/156979
- [ ] muparser: https://github.com/NixOS/nixpkgs/pull/150912
- [x] alliance: https://github.com/NixOS/nixpkgs/pull/157264
- [x] ats2: https://github.com/NixOS/nixpkgs/pull/157264
- [x] cdesktopenv: https://github.com/NixOS/nixpkgs/pull/157264
- [x] deadpixi-sam: https://github.com/NixOS/nixpkgs/pull/157264
- [ ] gnat6:
- [ ] heimdal:
- [x] hylafaxplus: https://github.com/NixOS/nixpkgs/pull/157264
- [x] ipvsadm: https://github.com/NixOS/nixpkgs/pull/157264
- [ ] ocamlPackages.camlidl: https://github.com/NixOS/nixpkgs/pull/157264
- [x] lazarus-qt: https://github.com/NixOS/nixpkgs/pull/157264
- [ ] libappindicator-gtk3:
- [ ] libappindicator-gtk2:
- [x] libf2c: https://github.com/NixOS/nixpkgs/pull/157279
- [ ] mlkit:
- [x] mlton20130715: https://github.com/NixOS/nixpkgs/pull/157264
- [x] mltonHEAD: https://github.com/NixOS/nixpkgs/pull/157264
- [x] munin: https://github.com/NixOS/nixpkgs/pull/157264
- [x] netboot: https://github.com/NixOS/nixpkgs/pull/157264
- [x] ocamlPackages.camlidl: https://github.com/NixOS/nixpkgs/pull/157264
- [x] ocamlPackages_4_03.camlp4: https://github.com/NixOS/nixpkgs/pull/157264
- [x] ocaml-ng.ocamlPackages_4_12.stdcompat: https://github.com/NixOS/nixpkgs/pull/157264
- [ ] perlPackages.CacheMemcachedFast:
- [ ] perlPackages.Razor2ClientAgent:
- [x] patchutils: https://github.com/NixOS/nixpkgs/pull/157264
- [ ] procdump: https://github.com/NixOS/nixpkgs/pull/157816
- [ ] reaverwps: https://github.com/NixOS/nixpkgs/pull/156976
- [ ] uae:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142338
