From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell.packages.ghc902.haskell-language-server: fix
Date: Tue, 13 Dec 2022 11:43:33 +0000
Message-ID: <205902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205902
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once again most of the problems are missing dependencies caused by generating expressions for one GHC version and building them on another GHC version.

In the case of `haskell-language-server` itself, a naïve
```nix
addBuildDepends (with self; [ hls-foo-plugin ... ]) super.haskell-language-server
```
resulted in cabal complaining because of multiple versions of a package being used (not actually different versions, merely different hashes). This is because `haskell-language-server` has an `overrideScope` which changes the versions of some dependencies, but `hls-foo-plugin` doesn't, resulting in multiple derivations being used for the same transitive dependency.

I solved this by making `callPackage` pass the `scope` through to the final derivation, so we can write the following correct idiom:
```nix
addBuildDepends (with self.haskell-language-server.scope; [ hls-foo-plugin ... ])
  super.haskell-language-server
```
crucially pulling the dependencies from the final package's scope which has all of the overrides applied.

This should really be done for every use of `add*Depends` so that things don't break when `overrideScope`s are added.

Targets https://github.com/NixOS/nixpkgs/pull/202022

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205902
base-commit: 1baf25788efcec93dcd2346a41db9c8bf40729ce
