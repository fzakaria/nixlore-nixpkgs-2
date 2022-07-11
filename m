From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/top-level/release-cross.nix: add Hydra jobs for pkgsCross.platform.nixStatic
Date: Mon, 11 Jul 2022 19:48:04 +0000
Message-ID: <181151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181151
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit causes Hydra to build `nixStatic` on non-NixOS platforms for which nixStatic is known to build correctly.

Providing Hydra builds of `nixStatic` on these platforms allows users to bootstrap their local nixpkgs system without either having to:

a. Trust binaries that came from a source other than Hydra or

b. Fight with their host distribution to satisfy all of nix's large    set of build dependencies (this is not easy!)

Currently there are two platforms in this set: mips64el-linux-gnuabi64 and powerpc64le-linux-gnu.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (`=buildPlatform`)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181151
base-commit: 3cc18bf489401989b415e2f49c13696ea1b628aa
