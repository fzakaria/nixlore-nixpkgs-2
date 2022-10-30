From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Sun, 30 Oct 2022 04:07:33 +0000
Message-ID: <196502.rc1008788854@nixpkgs.nixlore.dev>
In-Reply-To: <196502.patch.b45cf446ea50@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev> <196502.patch.b45cf446ea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#discussion_r1008788854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -1,11 +1,32 @@
> [...]
>  }:
>  
>  assert stdenvNoCC.hostPlatform.isAndroid ->
>    (flex != null && bison != null && python != null && rsync != null);
>  
>  let
> +
> +  darwin-endian-h = writeTextFile {

```suggestion
  # As part of building a hostPlatform=mips kernel, Linux creates and runs a
  # tiny utility `arch/mips/boot/tools/relocs_main.c` for the buildPlatform.
  # This utility references a glibc-specific header `byteswap.h`.  There is a
  # compatibility header in gnulib for most BSDs, but not for Darwin, so we
  # synthesize one here.
  darwin-endian-h = writeTextFile {
```
