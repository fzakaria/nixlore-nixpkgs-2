From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc*Binary: fix globbing
Date: Wed, 11 Oct 2023 10:51:46 +0000
Message-ID: <260410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260410
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the `--package-db="$out/lib/"ghc-*/package.conf.d` glob (this does not do what you think!).

Disable `nullglob` as it seems incompatible with the way globs are used throughout those files, and caused some errors to be silently ignored.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260410
base-commit: d49bdad5245ea429772dc835cc53f07f8b694973
