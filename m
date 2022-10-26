From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Wed, 26 Oct 2022 18:51:55 +0000
Message-ID: <196502.rc1006072797@nixpkgs.nixlore.dev>
In-Reply-To: <196502.r1157117546@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev> <196502.r1157117546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#discussion_r1006072797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/mips-darwin.patch b/pkgs/os-specific/linux/kernel-headers/mips-darwin.patch
> @@ -0,0 +1,50 @@
> [...]
> + #include <unistd.h>
> + #include <elf.h>
> +-#include <byteswap.h>
> + #define USE_BSD
> +-#include <endian.h>
> ++#if defined(__APPLE__)
> ++# include <libkern/OSByteOrder.h>
> ++# define bswap_16 OSSwapInt16

Could we avoid having to patch the kernel by creating a trivial derivation that puts something like this in `$out/include/byteswap.h` and then add that trivial derivation as an input if `stdenv.buildPlatform.isDarwin`?
```
# include <libkern/OSByteOrder.h>
# define bswap_16 OSSwapInt16
# define bswap_32 OSSwapInt32
# define bswap_64 OSSwapInt64
```
It looks like `OSSwapIntXX` are just macros, with no linkage, although I don't have a darwin machine so I can't check this.
