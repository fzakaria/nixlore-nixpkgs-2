From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Mon, 21 Feb 2022 04:18:27 +0000
Message-ID: <161156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch causes the autodetection code in `lib/systems/platforms.nix`     to return {} if it cannot detect the platform and one of the     platform.nix-detection-provided attributes (linux-kernel, gcc, and     rustc) are accessed, rather than silently assuming the "pc" platform     as was previously done.

It is definitely safe to assume that code using these attributes is     prepared to deal with `gcc` and `rustc` not being defined, because     many of the working entries in this file don't define it.

Regarding `linux-kernel` the situation is less certain, but some code     (`lib/systems/default.nix` for example) is already designed to deal     with that attribute being missing.  At worst it would result in an     "attribute not found" error.

While adding mips64el bootstrap support to nixpkgs, the silent     assumption that mips64el routers are actually Intel PCs caused     significant frustration.  This commit removes that assumption in order     to save people who port nixpkgs to new platforms in the future from     this frustration.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [X] aarch64-linux
  - [X] mips64el-linux
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161156
base-commit: 7feb7321d238e140b6d12682fe624b854fc755ef
