From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New functions for pkgs.haskell.lib
Date: Wed, 12 Apr 2023 21:48:46 +0000
Message-ID: <225945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225945
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I'd like to propose a couple of functions that should simplify the setup of Haskell projects.
I'm not aware if they're already available anywhere.

- [getHaskellPackagesDeps](https://github.com/deemp/telegram-bot-simple/blob/d5f70705c97681f18562b98e629a2e7183875197/flake.nix#L30) - provides a list of all packages from getCabalDeps of packages p1,p2,...pN minus packages p1, p2, ..., pN. This allows for developing local packages with other local packages as dependencies. Only non-local packages will be collected.

- [ghcForPackages](https://github.com/deemp/telegram-bot-simple/blob/d5f70705c97681f18562b98e629a2e7183875197/flake.nix#L42) - uses the previous function to construct a ghc with packages. It's a ghc with dependencies for local packages provided via an override of `haskell.packages`.

- It may be useful to provide a wrapper for `cabal` that puts the ghc with packages on `PATH` of `cabal`. That's a way to avoid conflicts between ghc versions in a devshell like https://github.com/NixOS/nixpkgs/issues/225895

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225945
