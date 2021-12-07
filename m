From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] OpenJDK: Fix incorrect version for macOS aarch64
Date: Tue, 07 Dec 2021 22:46:35 +0000
Message-ID: <149468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149468
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like using `17.30.19` for `aarch64-darwin` is wrong.

There is currently no `17.30.19` in https://cdn.azul.com/zulu/bin/

The sha256 seems to match the `17.30.15` macOS aarch64 file.

My guess is that either:
* there was a version `17.30.19` with the same hash that was removed.
* the `.30.19` for `aarch64` was copied over from `16.nix` (there is a `16.30.19`), the
  `sha256` was calculated using the `17.30.15` (perhaps with `nix-prefetch-git`) and
  the file did not need to be downloaded when testing since it was already in the store.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149468
base-commit: fd913080a997fdc9ac404090e2ea6dc415fc938d
