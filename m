From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Tue, 11 May 2021 06:56:32 +0000
Message-ID: <111034.c837948656@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-837948656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if I was having the same issue, possible. But thanks for bringing this to our attention @a-m-joseph.
> 
> My fix was to modify NixOS configuration to build some drivers directly into the kernel:
> 
> ```nix
> {
>   # Fix for not detecting the NVMe SSD
>   boot.kernelPackages = pkgs.linuxPackages_5_10;
>   boot.kernelPatches = [{
>     name = "pcie-rockchip-config.patch";
>     patch = null;
>     extraConfig = ''
>       NVME_CORE y
>       BLK_DEV_NVME y
>       NVME_MULTIPATH y
>       PCIE_ROCKCHIP y
>       PCIE_ROCKCHIP_EP y
>       PCIE_ROCKCHIP_HOST y
>       PHY_ROCKCHIP_DP y
>       PHY_ROCKCHIP_PCIE y
>       PHY_ROCKCHIP_USB y
>     '';
>   }];
> }
> ```
> 
> https://github.com/jakubgs/nixos-nanopc-t4#nixos-config
> 
> I will try to use `pkgs.linuxPackages_5_11` without the custom config and see how that works.

We could have those in nixos-hardware as well.
