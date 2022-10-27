From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Thu, 27 Oct 2022 00:40:42 +0000
Message-ID: <196502.rc1006299687@nixpkgs.nixlore.dev>
In-Reply-To: <196502.rc1006072797@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev> <196502.rc1006072797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#discussion_r1006299687
X-GitHub-Login: r-burns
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

Ah, great idea! This seems like a much cleaner solution, and doesn't require any patching.
