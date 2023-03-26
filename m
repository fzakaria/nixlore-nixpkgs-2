From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms
Date: Sun, 26 Mar 2023 10:19:33 +0000
Message-ID: <155642.c1484053066@nixpkgs.nixlore.dev>
In-Reply-To: <155642@nixpkgs.nixlore.dev>
References: <155642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155642#issuecomment-1484053066
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the heads up!
> 
> For no reason in particular I'm not a huge fan of NetworkManager, but I tried it and had the same experience -- it worked well. That made me curious, so I tinkered a bit today and was able to get things working well by _removing_ `extraModulePackages = [config.boot.kernelPackages.broadcom_sta];`, so the relevant parts of my config are currently:
> 
> ```nix
> networking = {
>     wireless.enable = true;
>     enableB43Firmware = true;
> };
> boot.kernelModules = ["kvm-intel" "wl" "b43"];
> ```
> 
> Also, as @ReplayCoding mentioned, I looked into things and it looks like nixpkgs already has basically the same patches as `broadcom-wl-dkms`.
> 
> For example, here is the source from the `broadcom-wl-dkms` arch package I had previously been using: https://github.com/archlinux/svntogit-community/tree/packages/broadcom-wl-dkms/trunk (the repo linked by OP looks like it's actually outdated compared to this).
> 
> Compare those patches to https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/broadcom-sta -- the commits there even reference `broadcom-wl-dkms`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/broadcom-sta/linux-6.1.patch
> 
> So in short, I think @johnk1917 can close this issue, as the package he's requesting is already implemented AFAIK.

Right now I'm trying to get BCM4360 (PCI card) working with `wpa_supplicant` with no success. 
With config you provided `ip` doesn't ouput card at all.
![image](https://user-images.githubusercontent.com/17229619/227769345-82d9abac-77c3-4509-a85c-96952fdf2e01.png)
