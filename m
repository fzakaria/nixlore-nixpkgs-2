From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Fri, 08 Jan 2021 08:36:53 +0000
Message-ID: <106031.rc553808388@nixpkgs.nixlore.dev>
In-Reply-To: <106031.patch.36e949f47bef@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev> <106031.patch.36e949f47bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#discussion_r553808388
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
> @@ -130,27 +122,25 @@ in
>  
>    config = {
>      fileSystems = {
> -      "/boot/firmware" = {
> -        device = "/dev/disk/by-label/${config.sdImage.firmwarePartitionName}";
> +      "/boot" = {
> +        device = "/dev/disk/by-label/${config.sdImage.bootPartitionName}";

There is a reason it is `/boot/firmware`, it is because it is an "opaque partition" that is used exclusively to hold u-boot for the raspberry pi. This partition **has** to be removed for Rockchip boards as their bootloader installed to an arbitrary location encroaches on that partition. This would break usage on Rockchip boards.

Additionally, having a separate boot partition is painful, unless we enlarge it enough to hold enough generations. (Which I see you have done).

Though, really it would be preferable to not have `/boot` as another partition by default.
