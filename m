From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 18:40:35 +0000
Message-ID: <90119.rc438994846@nixpkgs.nixlore.dev>
In-Reply-To: <90119.rc438871952@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev> <90119.rc438871952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#discussion_r438994846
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

This is not the "FIRMWARE", but the raspberry-pi-boot-chain specific config.txt, kernel, initrd, and old boot entries. And [yes it does](https://github.com/NixOS/nixpkgs/blob/8c521cb815afce585b828f4d72baadb069c88829/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh#L14). While the script has an option for `target`, the module does not implement a way to change it.

Anyway, this is the *expectation* for a mutable raspberry pi image.
