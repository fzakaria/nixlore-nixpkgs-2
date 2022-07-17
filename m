From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 10:49:27 +0000
Message-ID: <181802.c1186478450@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186478450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why `-lssp` is needed for your target? Normally `-lssp` is not needed as `libc` is supposed to provide `__stack_check_*` helpers: https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/configure.ac;h=446747311a6aec3c810ad6aa4190f7bd383b94f7;hb=HEAD#l6734.

It isn't `libssp.so` that is missing, it's `libssp_nonshared.a`.  It's needed because stdenv's Frankensteined build of gcc compiles the four gcc dependencies using `--disable-shared --enable-static` and then links the resulting *built-for-static-linkage* `.a` libraries into a *dynamically linked* executable.

Nothing else in nixpkgs needs this workaround because nothing else in nixpkgs tries to do that.  I'm not convinced that we should even expect it to work.  I can currently build my entire workstation environment out of nixpkgs on powerpc64le *except* for the web browsers (qutebrowser, firefox, ungoogled-chromium) and Rust packages that [use ring](https://github.com/briansmith/ring/pull/1057) -- only stdenv's gcc experiences this problem.  `nix build -f . -L `~~gcc10~~`gcc11` works fine without having to disable any hardenings.

I'd love to embark on a de-Frankensteinification of the way we build stdenv's gcc, but getting nontrivial changes to the bootstrap stages merged takes multiple months.  I've come to understand that I have a limited budget of attention from people who are confident enough to merge those kinds of things, and I have to be careful how I spend that budget.  Disabling a hardening flag, on one platform only, is low-risk for reviewers.

Here's the link failure if you're curious: https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1101878873
