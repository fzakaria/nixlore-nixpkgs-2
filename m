From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "build-rust-{crate,package}: cleanups"
Date: Sun, 18 Jun 2023 09:30:31 +0000
Message-ID: <238385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238385
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#237848

this PR removes the the verbose argument to buildCrate, which is still used in https://github.com/NixOS/nixpkgs/blob/ddad581c0d9d118dc2f376199ed5f65e44fd5950/pkgs/build-support/rust/build-rust-crate/default.nix#L347

This presumably breaks all usage of buildRustCrate, including crate2nix:
```
error: anonymous function at /nix/store/gkr8wg3dvxxvn0c4qpydklckc1rni5jk-source/pkgs/build-support/rust/build-rust-crate/build-crate.nix:6:1 called with unexpected argument 'verbose'

       at /nix/store/gkr8wg3dvxxvn0c4qpydklckc1rni5jk-source/pkgs/build-support/rust/build-rust-crate/default.nix:349:20:

          348|       };
          349|       buildPhase = buildCrate {
             |                    ^
          350|         inherit crateName dependencies
(use '--show-trace' to show detailed location information)
```

As this PR is mere cosmetic cleanup let's revert and think later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238385
base-commit: 30c0a2f73819cc71ff5ff270f6ae4aaafaf954ea
