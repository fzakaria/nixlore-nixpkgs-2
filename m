From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: developPackage requires a test-suite
Date: Tue, 27 Jul 2021 22:45:39 +0000
Message-ID: <131744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131744
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`developPackage` throws an error if the cabal file does not contain a `test-suite` section.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create a directory with just the following two files:
```
$ cat default.nix
let 
  pkgs = import <nixpkgs> { };
in 
  pkgs.haskellPackages.developPackage {
    root = ./.;
    modifier = drv:
      pkgs.haskell.lib.addBuildTools drv (with pkgs.haskellPackages;
        [ cabal-install
        ]);
  }
```
```
$ cat amy-test.cabal
cabal-version:      2.4
name:               amy-test
version:            1.0

library
  exposed-modules:  MyLib
  build-depends:    base >=4.7 && <5
  hs-source-dirs:   src
  default-language: Haskell2010

-- -- UNCOMMENT THIS BLOCK AND nix-shell SUCCEEDS
-- test-suite gray-extended-test
--   default-language: Haskell2010
--   type:             exitcode-stdio-1.0
--   hs-source-dirs:   test
--   main-is:          TestMain.hs
--   build-depends:
--     , base
--     , gray-extended
--     , test-framework
```
2. Invoke nix-shell. When I do this, I get the following error:
```
$ nix-shell --show-trace
error: while evaluating the attribute 'NIX_GHC' of the derivation 'ghc-shell-for-amy-test-1.0' at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'paths' of the derivation 'ghc-8.10.4-with-packages' at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'buildCommand' of the derivation 'hoogle-local-0.1' at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating 'optionalString' at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/lib/strings.nix:202:5, called from /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/development/haskell-modules/hoogle.nix:66:7:
while evaluating 'concatMapStringsSep' at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/lib/strings.nix:110:5, called from /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/development/haskell-modules/hoogle.nix:69:10:
while evaluating anonymous function at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/development/haskell-modules/hoogle.nix:69:40, called from undefined position:
value is null while a set was expected, at /nix/store/g2bm5amvm77m4w9gbf5g1wzbw22hyam2-nixos-21.05.1669.973910f5c31/nixos/pkgs/development/haskell-modules/hoogle.nix:69:43
```
3. Now uncomment the test-suite section in the cabal file and run `nix-shell` again. It succeeds.

### Expected behavior

`nix-shell` should succeed without a `test-suite` section in the cabal file.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@NixOS/haskell

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1669.973910f5c31 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.05.1669.973910f5c31"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
``````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131744
