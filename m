From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Wed, 20 Apr 2022 00:18:22 +0000
Message-ID: <169378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR consists of three commits, which should be reviewed independently (but sequentially).  You can merge any prefix of the three-commit series without breaking anything.

###### Motivation

The comments in `stdenv/linux/default.nix` disagree with what the code actually does.  In particular, the comments claim that the special static builds of libgmp/libmpfr/libmpc/libisl in stage3 are "[only used by GCC](https://github.com/NixOS/nixpkgs/blob/62745b65f4684a4772bd70fdfa09669a9c6af874/pkgs/stdenv/linux/default.nix#L304)".  This not quite correct: the "special" `stage3.gmp` ends up linked into the ephemeral coreutils which is built in stage4 (`stage4.coreutils`).

This PR fixes the code to agree with the comment and intent.

This also closes #168983 which was caused by a conflict between statically-linked libraries (`libgmp.a`) and dynamically-linked libraries (everything else) which were both compiled with `-fstack-protector`.  Mixing static and shared libraries in the presence of hardening flags is not generally well-supported, and is certainly not well-tested.  In particular, on some platforms `-fstack-protector` induces a link-time dependency on `libssp`, which is implemented differently for statically (`libssp_nonshared.a`) vs dynamically (`libssp.so`) linked objects; this causes link-time failures in the ephemeral `stage4.coreutils`.

###### Description of changes

The first commit c527af15 forces `gmp` to rebuild in stage4, using the stage4 stdenv, rather than recycling `stage3.gmp`.

The second commit cad68ef2 causes the implementation of `stage3` to agree with the intent and descriptive comment, by restricting the visibility of the specially-built libraries so they are visible only to `gcc-unwrapped`.  This will cause `stage4.coreutils` to use the ordinary `stage4.gmp` rather than the customized staticified `stage3.gcc-unwrapped.gmp`; because of this cad68ef2 requires c527af15.

The final commit 9dd7908c is strictly ergonomic; it appends "-stage4" to the `name` of the ephemeral coreutils that is used only for stdenv bootstrapping, so it can be distinguished easily from the final coreutils.  I found this to be extremely helpful when untangling what was going on here.


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [X] powerpc64le-linux
  - [x] mips64el-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169378
base-commit: f529aef3dd8daff2a8d342736974d97e1b9adde8
