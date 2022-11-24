From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.haskell-language-server: fix build
Date: Thu, 24 Nov 2022 13:19:55 +0000
Message-ID: <202676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202676
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required after the switch to GHC 9.2.4 in hackage2nix.

Note that the situation with Cabal flags is not optimal: since flags may add or remove dependencies (e.g. here the `auto` flag [controls](https://hackage.haskell.org/package/ghc-lib-parser-ex-9.2.0.4/dependencies) whether `ghc-lib-parser` is included if GHC 9.2 is used), we should tell hackage2nix that we want to disable the `auto` flag instead of doing it in `configuration-common.nix`. Then it could add the correct dependencies and also add the flag to the generated `configureFlags` itself.

EDIT: found https://github.com/NixOS/cabal2nix/blob/master/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Flags.hs, should we add `| name == "ghc-lib-parser-ex" = [disable "auto"]` in there?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202676
base-commit: a3653dc9ef5ffb2a48289bcdcc4e19fed52edfa5
