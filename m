From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gfortran12, gnat12: init at 12.1.0
Date: Fri, 06 May 2022 16:16:17 +0000
Message-ID: <171830.c1119782369@nixpkgs.nixlore.dev>
In-Reply-To: <171830@nixpkgs.nixlore.dev>
References: <171830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171830#issuecomment-1119782369
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff between 11 and 12:
```patch
diff '--color=auto' pkgs/development/compilers/gcc/11/default.nix pkgs/development/compilers/gcc/12/default.nix
54,55c54,55
< let majorVersion = "11";
<     version = "${majorVersion}.2.0";
---
> let majorVersion = "12";
>     version = "${majorVersion}.1.0";
61,71c61,67
<       ++ optional noSysDirs ../no-sys-dirs.patch
<       ++ optional (noSysDirs && hostPlatform.isRiscV) ../no-sys-dirs-riscv.patch
<       /* ++ optional (hostPlatform != buildPlatform) (fetchpatch { # XXX: Refine when this should be applied
<         url = "https://git.busybox.net/buildroot/plain/package/gcc/${version}/0900-remove-selftests.patch?id=11271540bfe6adafbc133caf6b5b902a816f5f02";
<         sha256 = ""; # TODO: uncomment and check hash when available.
<       }) */
<       ++ optional langAda ../gnat-cflags-11.patch
<       ++ optional langFortran ../gfortran-driving.patch
<       ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
<
<       ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
---
>       ++ optional noSysDirs ../gcc-12-no-sys-dirs.patch
>       ++ optional noSysDirs ../no-sys-dirs-riscv.patch
>       ++ [
>         ../gnat-cflags-11.patch
>         ../gcc-12-gfortran-driving.patch
>         ../ppc-musl.patch
>       ] ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
94c90
<     sha256 = "sha256-0I7cU2tUw3KhAQ/2YZ3SdMDxYDqkkhK6IPeqLNo2+os=";
---
>     sha256 = "sha256-Yv1jSInzHAK2SvLEaPBktHrRynhBHEWr5qxLX43RnHs=";
```
