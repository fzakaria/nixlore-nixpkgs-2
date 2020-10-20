From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apk-tools: fix build on darwin
Date: Tue, 20 Oct 2020 09:14:19 +0000
Message-ID: <101125.c712712165@nixpkgs.nixlore.dev>
In-Reply-To: <101125@nixpkgs.nixlore.dev>
References: <101125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101125#issuecomment-712712165
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those without darwin machines, here's the build log ATM.

Build log
```
$ nix-build -A apk-tools                                     
these derivations will be built:
  /nix/store/5jr6rvs3xczl9f1q2azs469l5jhijakw-apk-tools-2.10.5.drv
building '/nix/store/5jr6rvs3xczl9f1q2azs469l5jhijakw-apk-tools-2.10.5.drv'...
unpacking sources
unpacking source archive /nix/store/720yapms12br0qfd0px2k9m4h263asiv-apk-tools-2.10.5.tar.xz
source root is apk-tools-2.10.5
setting SOURCE_DATE_EPOCH to timestamp 1582035588 of file apk-tools-2.10.5/test/version.sh
patching sources
configuring
no configure script, doing nothing
building
build flags: -j4 -l4 SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash CC=cc SBINDIR=\$\(out\)/bin LIBDIR=\$\(out\)/lib LUA_LIBDIR=\$\(out\)/lib/lua/5.3 MANDIR=\$\(out\)/share/man DOCDIR=\$\(out\)/share/doc/apk INCLUDEDIR=\$\(out\)/include PKGCONFIGDIR=\$\(out\)/lib/pkgconfig
  GENERR  libfetch/ftperr.h
  GENERR  libfetch/httperr.h
  CC      libfetch/common.o
  CC      libfetch/ftp.o
  CC      libfetch/http.o
  CC      libfetch/openssl-compat.o
  CC      libfetch/file.o
  CC      libfetch/fetch.o
  AR      libfetch/libfetch.a
/nix/store/ksks2lqixy6d9wxj6gwsd1c9r94ajsaa-cctools-port-949.0.1/bin/ranlib: file: libfetch/libfetch.a(openssl-compat.o) has no symbols
  CC      src/archive.o
  CC      src/blob.o
src/archive.c:480:33: error: too many arguments to function call, expected 3, have 4
                r = mknod(atfd, fn, ae->mode, ae->device);
                    ~~~~~                     ^~~~~~~~~~
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/sys/stat.h:359:1: note: 'mknod' declared here
int     mknod(const char *, mode_t, dev_t);
^
src/archive.c:513:73: error: too few arguments to function call, expected 6, have 5
                                if (fsetxattr(fd, xattr->name, xattr->value.ptr, xattr->value.len, 0) < 0) {
                                    ~~~~~~~~~                                                       ^
/nix/store/qbbl5g6l5kx3zwjmkbcwflrzfrk6by0g-Libsystem-osx-10.12.6/include/sys/xattr.h:67:1: note: 'fsetxattr' declared here
int fsetxattr(int fd, const char *name, const void *value, size_t size, u_int32_t position, int options);
^
src/archive.c:536:7: error: implicit declaration of function 'utimensat' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
                r = utimensat(atfd, fn, times, atflags);
                    ^
src/archive.c:536:7: error: this function declaration is not a prototype [-Werror,-Wstrict-prototypes]
4 errors generated.
make[1]: *** [Make.rules:202: src/archive.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Make.rules:288: src/] Error 2
builder for '/nix/store/5jr6rvs3xczl9f1q2azs469l5jhijakw-apk-tools-2.10.5.drv' failed with exit code 2
error: build of '/nix/store/5jr6rvs3xczl9f1q2azs469l5jhijakw-apk-tools-2.10.5.drv' failed
```
