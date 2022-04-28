From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems/platforms.nix: use "32" instead of "o32" for mips32 ABI
Date: Thu, 28 Apr 2022 06:46:48 +0000
Message-ID: <170736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There is only one ABI for 32-bit MIPS chips.  Before mips64, it didn't really have a name.

The 64-bit MIPS ABI comes in two flavors, "n64" and "n32".  It is commonplace to refer to the old 32-bit ABI as "o32" (MIPS and SGI documents do this).

However, when configuring gcc, one must use `--with-abi=32`, not `--with-abi=o32`.

Let's keep GCC happy with this commit.

###### Things done

- Built on platform(s)
  - [X] mips64el-linux
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170736
base-commit: 5ee22becbdb3a6e5a6cea9f8b09f2d2a65d26581
