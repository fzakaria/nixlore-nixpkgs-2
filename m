From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sun, 08 Jan 2023 01:09:53 +0000
Message-ID: <209462.c1374677399@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374677399
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a few bugs in the [compare.sh](https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374609543) script.

Here are the build diffs of #209063 vs #209601 (this PR plus rebuild optimizations).

Personally I think focusing on added aarch64 rebuilds, while ignoring added rebuilds on all other platforms is just kooky.  That's why I kept the rebuild optimizations separate from this PR.

Lines starting with a `-` are rebuilds that happen in #209063 but do not happen in the optimized version of this PR.  Lines starting with a `+` are rebuilds that are added by the optimized version of this PR.

Bottom line is that it's the same number of `gcc` builds (two removed, two added), one fewer `gettext` build, one extra `binutils` build, and a bunch of tiny stuff.

Frankly I think the fixation on rebuilds (and only aarch64 rebuilds, ignoring all other platforms) is pretty silly.  But I will play along.

```
+acl-2.3.1.drv
+attr-2.5.1.drv
+autoconf-2.71.drv
+autoconf-2.71.drv
+automake-1.16.5.drv
+automake-1.16.5.drv
+bash-5.2-p15.drv
+bash-5.2-p15.drv
+bash-5.2-p15.drv
+binutils-2.39.drv
+bison-3.8.2.drv
+bzip2-1.0.8.drv
+coreutils-9.1.drv
+coreutils-9.1.drv
+diffutils-3.8.drv
+ed-1.18.drv
+file-5.43.drv
+file-5.43.drv
+findutils-4.9.0.drv
-gcc-9.5.0.drv
-gcc-9.5.0.drv
-gettext-0.21.drv
+gawk-5.2.1.drv
+gcc-11.3.0.drv
+gcc-11.3.0.drv
+glibc-2.35-224.drv
+glibc-iconv-2.35.drv
+gmp-with-cxx-6.2.1.drv
-gmp-with-cxx-stage2-6.2.1.drv
+gmp-with-cxx-stage3-6.2.1.drv
+gmp-with-cxx-stage4-6.2.1.drv
+gnugrep-3.7.drv
+gnum4-1.4.19.drv
+gnum4-1.4.19.drv
+gnumake-4.4.drv
+gnumake-4.4.drv
+gnused-4.9.drv
+gnutar-1.34.drv
+gnutar-1.34.drv
+gzip-1.12.drv
-isl-stage2-0.20.drv
+isl-stage3-0.20.drv
-libmpc-stage2-1.2.1.drv
+libidn2-2.3.2.drv
+libmpc-1.2.1.drv
+libmpc-stage3-1.2.1.drv
+libtool-2.4.7.drv
+libtool-2.4.7.drv
+libunistring-1.0.drv
+libxcrypt-4.4.33.drv
+lzip-1.23.drv
-mpfr-stage2-4.1.1.drv
+mpfr-4.1.1.drv
+mpfr-stage3-4.1.1.drv
+patch-2.7.6.drv
+patchelf-0.15.0.drv
+patchelf-0.15.0.drv
+pcre-8.45.drv
+perl-5.36.0.drv
+texinfo-6.8.drv
+xz-5.4.0.drv
+xz-5.4.0.drv
+xz-5.4.0.drv
+zlib-1.2.13.drv
```
