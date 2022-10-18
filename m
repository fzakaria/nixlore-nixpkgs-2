From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Tue, 18 Oct 2022 09:49:35 +0000
Message-ID: <137877.c1282126233@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1282126233
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured it out. The problem is three-parts:

1. `ENABLE_DARWIN_AT_RPATH` not defined
2. `libgcc` breakage with gcc 11.3 (https://github.com/NixOS/nixpkgs/pull/171792)
3. `Assertion 'info[DT_RUNPATH] == NULL' failed` in rtld

Let's discuss one by one:

## `ENABLE_DARWIN_AT_RPATH` not defined

The configure script does appears to be broken, and the problem does not occur for gcc 11.3 with [the patchset used by Homebrew](https://github.com/Homebrew/formula-patches/blob/8184603db1db7da12d0fbfa47e1329ba0e21558e/gcc/gcc-11.3.0-arm.diff).

## `libgcc` breakage with gcc 11.3

https://github.com/NixOS/nixpkgs/pull/171792 downgraded gcc11 to 11.2 because it broke the standalone `libgcc`:

```
make: *** No rule to make target 'emutls_s.o', needed by 'libemutls_w.a'.  Stop.
```

Because we build the standalone `libgcc` with `--disable-shared`, `libemutls_s.o` is [natually not built](https://github.com/gcc-mirror/gcc/blob/2d280e7eafc086e9df85f50ed1a6526d6a3a204d/libgcc/fixed-obj.mk#L29-L32). I wrote [a small patch](https://gist.github.com/zhaofengli/47cf90f0c652f48a039b5121610d242d) to fix it. 

## `Assertion 'info[DT_RUNPATH] == NULL' failed` in rtld

The assertion occurs when loading rtld itself:

```console
[macos:nixpkgs]$ nix-build -A pkgsCross.aarch64-multiplatform.stdenv.cc.libc
/nix/store/89x0fgys5n5whsqvs72gazljzjg8xgdi-glibc-aarch64-unknown-linux-gnu-2.35-163
[linux:nixpkgs]$ /nix/store/89x0fgys5n5whsqvs72gazljzjg8xgdi-glibc-aarch64-unknown-linux-gnu-2.35-163/lib/ld-linux-aarch64.so.1 
Inconsistency detected by ld.so: ./get-dynamic-info.h: 118: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
```

[The assertion](https://github.com/bminor/glibc/blob/f94f6d8a3572840d3ba42ab9ace3ea522c99c0c2/elf/get-dynamic-info.h#L118-L119) makes sense because rtld itself is not supposed to have a RPATH or RUNPATH. But why does it have a RUNPATH? Let's see:

```console
[macos:nixpkgs]$ readelf -a /nix/store/89x0fgys5n5whsqvs72gazljzjg8xgdi-glibc-aarch64-unknown-linux-gnu-2.35-163/lib/ld-linux-aarch64.so.1 | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: []
```

Wait, it's empty! This is a bit suspicious... Maybe it was shrinked during the fixup phase?

```console
[macos:nixpkgs]$ nix-build -E 'with import ./. {}; pkgsCross.aarch64-multiplatform.stdenv.cc.libc.overrideAttrs (_: { dontPatchELF = 1; })'
/nix/store/rk7m7bhka5lsn9snp2zqnmpsc1bs00sy-glibc-aarch64-unknown-linux-gnu-2.35-163
[macos:nixpkgs]$ readelf -a result/lib/ld-linux-aarch64.so.1 | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/9rb5qaba71mkgfgd8wfqg03cmi46xarg-apple-framework-CoreFoundation-11.0.0/Library/Frameworks]
```

Indeed! Pretty amusing to see a Linux ELF with CoreFoundation in the RUNPATH. The culprit is [this](https://github.com/NixOS/nixpkgs/blob/d9f2904cb7a36377c75beefa04eb2fc9f43f198d/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L227-L231):

```bash
# This is outside the DONT_SET_RPATH branch because it's more targeted and we
# usually want it (on Darwin) even if DONT_SET_RPATH is set.
if [ -n "${NIX_COREFOUNDATION_RPATH:-}" ]; then
  extraAfter+=(-rpath $NIX_COREFOUNDATION_RPATH)
fi
```

`NIX_COREFOUNDATION_RPATH` is set [here](https://github.com/NixOS/nixpkgs/blob/02ad70f21fedf9695081524f3988fd362f80304a/pkgs/stdenv/darwin/default.nix#L679). Let's try clearing it:

```console
[macos:nixpkgs]$ cat glibc-hack.nix
let
  pkgs = import ./. {};
  stdenv = pkgs.pkgsCross.aarch64-multiplatform.stdenv;
  libc = stdenv.cc.libc.overrideAttrs (old: {
    dontPatchELF = 1;
    preBuild = ''
      export NIX_COREFOUNDATION_RPATH=
    '';
  });
in libc
[macos:nixpkgs]$ nix-build glibc-hack.nix
/nix/store/fqsakyml0ll8y4byc3qj6yb9k78bnm4x-glibc-aarch64-unknown-linux-gnu-2.35-163
[linux:nixpkgs]$ /nix/store/fqsakyml0ll8y4byc3qj6yb9k78bnm4x-glibc-aarch64-unknown-linux-gnu-2.35-163/lib/ld-linux-aarch64.so.1 
/nix/store/fqsakyml0ll8y4byc3qj6yb9k78bnm4x-glibc-aarch64-unknown-linux-gnu-2.35-163/lib/ld-linux-aarch64.so.1: missing program name
Try '/nix/store/fqsakyml0ll8y4byc3qj6yb9k78bnm4x-glibc-aarch64-unknown-linux-gnu-2.35-163/lib/ld-linux-aarch64.so.1 --help' for more information.
```

Things are looking good. Let's apply [the fix](https://github.com/zhaofengli/nixpkgs/commit/34ed5d5594c27fcdda0ed0b60a9cab9b6e5eb87f) and verify our work:

```
[macos:nixpkgs]$ nix-build -A pkgsCross.aarch64-multiplatform.hello
/nix/store/npy3b4i7iily58r3xp4mh92nn8phnah6-hello-aarch64-unknown-linux-gnu-2.12.1
[linux:nixpkgs]$ /nix/store/npy3b4i7iily58r3xp4mh92nn8phnah6-hello-aarch64-unknown-linux-gnu-2.12.1/bin/hello
Hello, world!
```

Success!

## PRs

Since the freeze period for critical packages has begun for 22.11, let's apply the fix in two parts:

1. Fix `NIX_COREFOUNDATION_RPATH` for `glibc`: #196564.
2. Bump `gcc11` on Darwin to 11.3 with the new patchset and `libgcc` fix: #196565. This will probably have to wait until branch-off.

## How to test

You can try out the fix [on this branch](https://github.com/zhaofengli/nixpkgs/commits/darwin-cross-linux) with minimal rebuilds:

```
nix-build -A pkgsCross.aarch64-multiplatform.hello
```
