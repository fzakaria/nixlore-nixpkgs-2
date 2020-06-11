From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Thu, 11 Jun 2020 15:29:32 +0000
Message-ID: <90119.rc438871952@nixpkgs.nixlore.dev>
In-Reply-To: <90119.patch.476c8e075496@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev> <90119.patch.476c8e075496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#discussion_r438871952
X-GitHub-Login: matthewbauer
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

Does all of the rpi firmware need to be in /boot? I was hoping it was just that one .dtb fille.
