From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] RFC: stdenv: enable parallel builds by default in make-derivation.nix
Date: Mon, 25 Oct 2021 22:47:19 +0000
Message-ID: <142904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142904
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vast majority of packages can be built in parallel without problems.
My initial goal was to speed up initial bootstrap slightly where
packages like `bison` or `coreutils` happened to build sequentially
kist because it's a default.

This change flips the default to parallel builds for make-based
derivations. We expect some build failure fallou which in worst case
should be easy to fix with:

    # <why it fails>
    enableParallelBuilding = false;

Issue: https://github.com/NixOS/nixpkgs/issues/142338

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142904
base-commit: a66d9c85c98fa11cf6eaa3ea6af279d1473d1a96
