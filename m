From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doas: drop patch, use dontAddStaticConfigureFlags instead
Date: Tue, 06 Jun 2023 02:01:56 +0000
Message-ID: <236184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236184
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The configure script that comes with doas does not understand `--disable-shared`, which nixpkgs sometimes adds to `configureFlags`.

Previously, doas included a patch that would cause its configure script to ignore this flag instead of rejecting it.  This commit drops that patch and instead uses `dontAddStaticConfigureFlags=false` (introduced in b0b5ef7286dca098f40f5075175105c3c0dfbe05) to prevent nixpkgs adding `--disable-shared` to doas' configureFlags.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] mips64el-linux
  - [x] mips64el-linux32
  - [x] powerpc64le-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236184
base-commit: 9b34aacbc7df9b1531b4ce2943ed473a7a465166
