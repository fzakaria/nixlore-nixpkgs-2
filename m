From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Fri, 29 Apr 2022 06:20:57 +0000
Message-ID: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**Only the final commit is unique to this PR.**

Reviewers: pleases click "Commits" then click the last commit in order to see the diff.  All the other commits are part of PRs which will (I would hope) merge before this one: #169378 (first five commits) and #170400 (second-to-last commit).

###### Description of changes

This commit causes `powerpc*-*-gnu` to be configured with 64-bit `long double` (the same as ordinary `double`) rather than the nonstandard, non-IEEE "IBM double" format from AIX.

This hopefully resolves a large number of package test failures caused by weird nonstandard floating-point semantics.

There is a rather long comment included in gcc/common/platform-flags.nix explaining the situation and the reasoning.  I will move that into the commit message as this PR gets closer to mergeability.

###### Background

This is a continuation of the work in #170402, which I don't seem to be able to reopen even though I closed it (I guess you can only reopen self-closed bugs, not PRs?).

I think we have a working combination here, and `pkgsStatic` now interacts correctly with the rest of nixpkgs, the way it does on arm64 and x86, with no weird link failures.  Still marked as draft while I finish rebuilding the world and use this for a while on my workstation.

###### Notes to be integrated into final commit message

* The "fat binary" scheme is called a [GNU IFUNC](https://www.sourceware.org/glibc/wiki/GNU_IFUNC).

* [Here](https://sourceware.org/git/?p=glibc.git;a=blob;f=INSTALL;h=237a2f9482269ae2401100a1da974c1cb2a8221a;hb=HEAD#l519) is where glibc says that it won't let you build it without AIX 128-bit long-doubles unless you also give up IEEE 128-bit long-doubles.  To have only one long-double and have it be IEEE, glibc insists you use 64-bit long-doubles.  I'm starting to understand why the musl people are so insistent about not wanting anything to do with this...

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
GitHub: https://github.com/NixOS/nixpkgs/pull/170857
base-commit: cfcccfa57228d057d06f4f7ecd4e1b71d821c0b5
