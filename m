From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] recoll: fix cross
Date: Wed, 07 Jun 2023 17:52:05 +0000
Message-ID: <236492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit fixes cross-compilation of recoll by:

1. Disabling the python module when cross compiling

2. Removing `file` from `nativeBuildInputs`, since it leaks into    recoll-*.so, and forcing use of the hostPlatform `file` by adding    the configureFlag that does that.

3. Adding `qtbase` to `nativeBuildInputs` if `withGui`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (cross from `x86_64-linux`)
  - [x] powerpc64le-linux
  - [ ] mips64el-linux (in progress)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236492
base-commit: ebd6b2457c6f7e7b45f2d0c5876affe975721de0
