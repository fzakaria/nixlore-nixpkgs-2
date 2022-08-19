From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generated haskell packages include incorrect dependencies
Date: Fri, 19 Aug 2022 10:31:44 +0000
Message-ID: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*It would be nice if anybody here could give me a hint at correct maintainers; perhaps `cabal2nix` maintainers?*

### Describe the bug

In [the generated nix expression for the hackage packages](https://raw.githubusercontent.com/NixOS/nixpkgs/nixos-unstable/pkgs/development/haskell-modules/hackage-packages.nix) `singletons-base_3_1` incorrectly depends on `singletons-th` instead of `singletons-th_3_1` as specified in the `cabal` file.  

This is an issue because `singletons-th` 3.0 won't build with `ghc924`. 

Relevant code:
```nix 
  "singletons-base_3_1" = callPackage
    ({ mkDerivation, base, bytestring, Cabal, deepseq, directory
     , filepath, pretty, process, singletons, singletons-th, tasty
     , tasty-golden, template-haskell, text, th-desugar, turtle
     }:
     mkDerivation {
       pname = "singletons-base";
       version = "3.1";
       sha256 = "1bsfbdbfwiq2nis3r95x06r0q9iypyz4hkvmgvk56bwj6421k7kd";
       revision = "1";
       editedCabalFile = "12p0xzmrkn2bjz6wf9i291bh47s9c0ziz6cvvja65vnzwd8l60ry";
       setupHaskellDepends = [ base Cabal directory filepath ];
       libraryHaskellDepends = [
         base pretty singletons singletons-th template-haskell text
         #                      ^ this should be `singletons-th_3_1`
         th-desugar
       ];
       testHaskellDepends = [
         base bytestring deepseq filepath process tasty tasty-golden text
         turtle
       ];
       description = "A promoted and singled version of the base library";
       license = lib.licenses.bsd3;
       hydraPlatforms = lib.platforms.none;
     }) {};
```


### Expected behavior

- if in a cabal file it's specified that a library depends on a specific version and this version is in `nixpkgs`, make the package depend on that version of the library.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187430
