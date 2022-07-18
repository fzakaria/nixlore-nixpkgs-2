From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: Use proper absolute path in haskell builds
Date: Mon, 18 Jul 2022 23:13:06 +0000
Message-ID: <182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182023
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This fixes small issues with the Haskell generic-build scripts.
The old build scripts did not really take into account that we sometimes want to build the Cabal/Setup.hs layer with GHC9 and compile the actual project with GHC8. Some Haskell libraries however need this.

By using the absolute paths to the compilers, we make it possible to override them separately.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182023
base-commit: 5d3aac18a259249fdb6f01ae30eca05d691f7f0f
