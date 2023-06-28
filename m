From: "tbidne" <tbidne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Wed, 28 Jun 2023 01:08:38 +0000
Message-ID: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Resolves https://github.com/NixOS/nixpkgs/issues/215073.

There are two problems:

## 1. Test dependencies

For starters, the error described in the issue is due to the tests requiring `z3` at runtime:
```
rest: z3: createProcess: posix_spawnp: does not exist (No such file or directory)
```
The tests also require `graphviz`.

### Fix

This is fixed with:
```nix
rest-rewrite = overrideCabal (drv: {
  testToolDepends = (drv.testToolDepends or [ ]) ++ [ pkgs.graphviz pkgs.z3 ];
  ...
}) super.rest-rewrite;
```
It appears to me that it might be nicer to fix the derivation in `hackage-packages.nix` i.e. something like:
```diff
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index e1993ae80dd..8505ba1de6f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -249671,8 +249671,8 @@ self: {
      }) {};
 
   "rest-rewrite" = callPackage
-    ({ mkDerivation, base, containers, hashable, monad-loops, mtl
-     , parsec, process, QuickCheck, text, time, unordered-containers
+    ({ mkDerivation, base, containers, hashable, graphviz, monad-loops, mtl
+     , parsec, process, QuickCheck, text, time, unordered-containers, z3
      }:
      mkDerivation {
        pname = "rest-rewrite";
@@ -249687,11 +249687,11 @@ self: {
          unordered-containers
        ];
        doHaddock = false;
+       testSystemDepends = [ graphviz z3 ];
        description = "Rewriting library with online termination checking";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
-     }) {};
+     }) {inherit (pkgs) graphviz z3;};
 
   "rest-snap" = callPackage
     ({ mkDerivation, base, base-compat, bytestring, case-insensitive
```
But I am not sure how to do that / if it is any better.

## 2. Missing directory

Once those dependencies are present, you will encounter a different error:
```
Drawing graph
rest: graphs/fig4.dot: withFile: does not exist (No such file or directory)
```
This is due to the lines [here](https://github.com/zgrannan/rest/blob/3add34536750e17a3c438277f37b1146db492395/src/Language/REST/Dot.hs#L96):
```haskell
mkGraph :: String -> DiGraph -> IO ()
mkGraph name graph = do
  let dotfile = printf "graphs/%s.dot" name
  let pngfile = printf "graphs/%s.png" name
  writeFile dotfile (graphString graph)
  result <- readProcessWithExitCode "dot" ["-Tpng", dotfile, "-o", pngfile] ""
  print result
```
In particular, the `writeFile` call requires the `graphs` directory to exist, but because it is not copied over during out-of-tree builds (it contains no source files), it does not exist, hence fails on nix.

### Fix

This is fixed with:
```nix
rest-rewrite = overrideCabal (drv: {
  ...
  # Test suite 'rest' relies on the relative dir graphs/ existing. This
  # is a problem for "out of tree" builds, as the directory is not copied
  # over.
  postPatch = ''
    mkdir graphs
  '';
}) super.rest-rewrite;
```
Once again there are possible alternative solutions e.g. adding the following to the cabal file:
```cabal
extra-source-files:
  graphs/.DONOTDELETE
```
I attempted this via a patch but wasn't able to get it to work :shrug:.

## Misc

Sadly `liquidhaskell` -- which was transitively broken by `rest-rewrite` -- is still broken for another reasons, hence its move to `broken.yaml`. `liquid-fixpoint` now works, however.

Also, the transitive/hackage-packages.nix files were updated via `regenerate-hackage-packages.nix`.

Please let me know what changes I should make. Thanks!

## Prerequisites

The following is a list of of tasks that must be completed before this PR is merged.

- `rest-rewrite`
  - [x] [PR](https://github.com/zgrannan/rest/issues/37) merged.
  - [ ] New hackage release.
  - [ ] Updated in `nixpkgs`.
- `cabal2nix`
  - [x] [PR](https://github.com/NixOS/cabal2nix/pull/605) merged.
  - [x] Updated in `nixpkgs`.
- [ ] This PR modified to remove `rest-rewrite` from broken package list only. The other changes will not be needed once the other actions are completed.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240235
base-commit: 0aaf2b2ebc2abcdcea54bc2a3ba6c383ccea7b22
