From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 23:51:08 +0000
Message-ID: <90119.rc439130633@nixpkgs.nixlore.dev>
In-Reply-To: <90119.rc438871952@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev> <90119.rc438871952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#discussion_r439130633
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix
> @@ -18,13 +18,20 @@
> [...]
>        "${config.system.build.installBootLoader} ${config.system.build.toplevel} -d ./firmware";
>      # As the boot process is done entirely in the firmware partition.
>      populateRootCommands = "";
>    };
>  
> +  fileSystems."/boot/firmware" = {
> +    # This effectively "renames" the loaOf entry set in sd-image.nix
> +    mountPoint = "/boot";

`sd-image.nix` is built with the assumption that it builds a generic non-raspberry-pi image, which *coincidentally* ends up having the u-boot for the raspberry pi pre-installed. The "FIRMWARE" partition is u-boot for raspberry pi 3. Maybe it needs to be renamed "UBOOT4RPI" :).

Now, the confusing part, I think.

The `sd-image-raspberrypi4` re-uses the `sd-image.nix` stuff. The FAT32 partition here is **not** for u-boot, but rather it is the usual raspberry pi boot chain, with the kernel and initrd on the partition.

What this thing does, is that it it re-uses the definition for the mountpoint `/boot/firmware`, as configured in `sd-image.nix`, and properly mounts the FAT32 partition on `/boot` *as expected with the raspberry pi boot chain* and our raspbperryPi "loader" options.

This is basically cheating and re-using something that wasn't exactly built for use that way.

We want to avoid putting too much in the FAT partition, but it is required with the raspberry pi toolchain.
