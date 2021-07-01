From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Thu, 01 Jul 2021 15:55:09 +0000
Message-ID: <123989.c872360134@nixpkgs.nixlore.dev>
In-Reply-To: <123989@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-872360134
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change broke glibc on armv7l:
```
/build/build/elf/sln /build/build/elf/symlink.list
make[1]: *** [Makefile:115: install-symbolic-link] Segmentation fault (core dumped)
make[1]: Leaving directory '/build/glibc-2.32'
make: *** [Makefile:12: install] Error 2
builder for '/nix/store/hrrfkbfywf8awmj84gkasj3zck5p4s3l-glibc-2.32-48.drv' failed with exit code 2
```
According to https://sourceware.org/glibc/wiki/PortStatus `--enable-static-pie` is not supported on armv7l:

> This feature is currently supported on i386, x86_64 and x32 with binutils 2.29 or later, and on aarch64 with binutils 2.30 or later.

On [Debian](https://salsa.debian.org/glibc-team/glibc/-/tree/sid/debian/sysdeps) and [Gentoo](https://bugs.gentoo.org/719444) `--enable-static-pie` is enabled only on supported platforms.

Reverting 61c74e1aee1 (on top of 59ef8087a3d) allowed me to successfully build glibc on armv7l.
