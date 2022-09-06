From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: fix uname.processor for powerpc and mips64
Date: Tue, 06 Sep 2022 08:06:11 +0000
Message-ID: <189967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Cross-compilation of anything downstream of gtk3 requires qemu (due to gobject-introspection); qemu is built with `--target-list=*-linux-user`.  Without this commit, those qemu builds will fail on a powerpc64le buildPlatform due to qemu being configured with `--cpu=powerpc64le` instead of `--cpu=ppc64le`.  Unfortunately the build failure message from qemu in this situation is extremely cryptic.

The root cause turns out not to be the qemu expression, but rather the fact that on powerpc64le `hostPlatform.uname.processor` returns the gnu-name (powerpc64le) for the cpu instead of the linux-name (ppc64le) for the cpu.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
  - [x] mips64el-linux (cross from powerpc64le-linux)
- [x] Tested compilation of many packages that depend on this change: full workstation environment
- [x] Tested basic functionality of many binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189967
base-commit: 3f5dc2ce41f4ecaa9a2f0f05b6d867811f1849b5
