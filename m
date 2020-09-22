From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 22:15:08 +0000
Message-ID: <98499.c697011010@nixpkgs.nixlore.dev>
In-Reply-To: <98499@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#issuecomment-697011010
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makeconf is included into the Makefile so you should be able to set PREFIX, BLAS and LAPACK in makeFlags.

Yea that would have been nicer, but apparently the flags are not passed to ld:

```
extra flags after to /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld:
  -rpath
  /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib
  -rpath
  /nix/store/z5g0y84g2iknwwgfhw9wslbbzgw1w22k-gfortran-9.3.0-lib/lib
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /build/ccOyKBv6.o: in function `ztest_':
tqr1up.f:(.text+0x18d): undefined reference to `zgerc_'
/nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/ld: /build/ccOyKBv6.o: in function `ctest_':
```

Though it does work if I use `NIX_LDFLAGS`. Thanks for the idea.
