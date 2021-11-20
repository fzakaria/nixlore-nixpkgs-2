From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 05:27:41 +0000
Message-ID: <146725.rc753636720@nixpkgs.nixlore.dev>
In-Reply-To: <146725.rc753626276@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.rc753626276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753636720
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
> @@ -14,9 +14,10 @@
>    boot.consoleLogLevel = lib.mkDefault 7;
>  
>    # The serial ports listed here are:
> +  # - ttyS2: for RockPro64 and Rock64 (1500000 baud to match the bootloader)
>    # - ttyS0: for Tegra (Jetson TX1)
>    # - ttyAMA0: for QEMU's -machine virt
> -  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
> +  boot.kernelParams = [ "console=ttyS2,1500000n8" "console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0" ];

I only got console/boot/login output on the serial port when I put the `ttyS2` entry first. That sounds like it'd be related, but in this case it binds to the left-most one. Is that the behaviour you'd currently expect?

Sounds like for now I should just leave it alone and make sure the Rock[Pro]64 wiki page mentions how to edit `extlinux.conf` to add the console parameter, and says to make sure to have it in your NixOS configuration.
