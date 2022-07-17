From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 04:37:04 +0000
Message-ID: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a more-focused version of the same change in #168983, which I am unable to reopen.  I closed that PR [too hastily](https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1186393191); unfortunately it is still needed on powerpc64le.

Stage3 of the stdenv bootstrap attempts to link libraries compiled for static linkage (i.e. `*.a`) into a dynamically-linked executable.  On powerpc64le this is not supported if the library compiled for static linkage was built using `-fstack-protector`, because that option requires `-lssp` (edit: or equivalent) for dynamically-linked executables but uses a different library (`-lssp_nonshared`) for statically-linked executables.

As a workaround, we simply disable `-fstack-protector` in the statically-linked `lib{gmp,mpc,mpfr,isl}-stage3` derivations.  These are not visible from outside of `stdenv`.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181802
base-commit: 8d78af079998a0dcb47b277da307ec963636cf26
