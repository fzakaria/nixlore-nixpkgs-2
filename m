From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 10:09:04 +0000
Message-ID: <226145.rc1178934119@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1178934119
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -82,7 +82,10 @@ rec {
>      isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
>      isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
>  
> -    isEfi = [
> +    isUefi         = { /* kernel = kernels.windows; replace with none? */ abi = abis.coff; vendor = vendors.pc; }; # this may not be restrictive enough? TODO

```suggestion
    isUefi         = { abi = abis.uefi; kernel = kernels.none; };
```

The most distinctive thing about UEFI, from a "linker's point of view" is that it has its own calling convention (ABI).  Indeed, when Linux prostrates itself to venerate the firmware, it assumes the [`EfiApi` calling convention](https://wiki.osdev.org/Using_UEFI_Runtime_Services_in_your_Kernel).
