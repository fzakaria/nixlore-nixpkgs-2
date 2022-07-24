From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samtools: Fix cross-compilation
Date: Sun, 24 Jul 2022 15:23:47 +0000
Message-ID: <182705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182705
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests require bgzip which comes from the htslib package (and is not
available when cross-compiling).

This did not cause problems prior to
41485e7337baca768dc542c553a9d66030df7b33 as tests were not run in
cross-compilation.

`nix build -f . pkgsCross.musl64.pkgsStatic.samtools` fails on `master` and works with this PR

The standard package is unchanged (same hash)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182705
base-commit: f73b6e98b1e89810700c610c4c76c4715e1e63bc
