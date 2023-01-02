From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nss: set -DNS_PTR_LE_32=1 if isILP32
Date: Mon, 02 Jan 2023 01:28:46 +0000
Message-ID: <208698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208698
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A comment in RNG_RandomUpdate() (drdbg.c) says to add the `-DNS_PTR_LE_32=1` flag on ILP32 platforms.

Without this PR, pkgsCross.mips64el-linux-gnuabin32.nss fails to build.  With this PR, it succeeds.

This PR includes the commit found in #208697

###### Things done

- Built on platform(s)
  - [x] mips64el-linux-gnuabin32
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208698
base-commit: 789db3cfd51dfd7dbb2ac92d89ee431bf21322a1
