From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gcc: if hostPlatform.isPower64, configure with "--with-long-double-64"
Date: Tue, 26 Apr 2022 10:13:58 +0000
Message-ID: <170402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update 2022-Apr-28:** I think we have a working combination here, and `pkgsStatic` now interacts correctly with the rest of nixpkgs, the way it does on arm64 and x86, with no weird link failures.  Still marked as draft while I finish rebuilding the world and use this for a while on my workstation.

This PR builds on #169378 (first five commits) and #170400 (second-to-last commit).  Only the final commit is unique to this PR.

###### Description of changes

This commit causes `powerpc*-*-gnu` to be configured with 64-bit `long double` (the same as ordinary `double`) rather than the nonstandard, non-IEEE "IBM double" format from AIX.

This hopefully resolves a large number of package test failures caused by weird nonstandard floating-point semantics.

There is a rather long comment included in gcc/common/platform-flags.nix explaining the situation and the reasoning.

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
  - [ ] x86_64-linux (in progress)
  - [ ] aarch64-linux (in progress)
  - [ ] mips64le-linux (in progress)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170402
base-commit: d6b996030dd21c6509803267584b9aca3e133a07
