From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btrfs-progs: allow to build without python bindings
Date: Sat, 13 Aug 2022 22:23:21 +0000
Message-ID: <186527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186527
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Python cross-compilation is quite difficult, and doesn't work in several situations, such as:

https://github.com/NixOS/nixpkgs/issues/186525

Let's give people the option of cross-compiling `btrfs-progs` to hostPlatforms for which we cannot cross-compile python.  Unfortunately btrfs-progs insists on a special configure flag `--disable-python`; simply being unable to find python isn't enough.

###### Things done

- Built on platform(s)
  - [x] mips64el-linux-gnuabin32 (cross from powerpc64le-linux)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186527
base-commit: b57e4951e2a816ca28c608ade958077bb3e477e0
