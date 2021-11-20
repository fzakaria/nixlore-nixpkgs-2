From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ubootRockPro64/ubootRock64: Combined SD/MMC image and SPI image
Date: Sat, 20 Nov 2021 03:14:34 +0000
Message-ID: <146725.rc753626276@nixpkgs.nixlore.dev>
In-Reply-To: <146725.patch.9fe548d20865@nixpkgs.nixlore.dev>
References: <146725@nixpkgs.nixlore.dev> <146725.patch.9fe548d20865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146725#discussion_r753626276
X-GitHub-Login: samueldr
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

This might not work as expected *universally*.

E.g. if there is still a `tty0` or `ttyAMA0` or `ttyS0`, the console will only bind to the "rightmost valid one".

This is because we don't have console multiplexing. There's WIP work for it (https://github.com/NixOS/nixpkgs/pull/123039) but it's stuck on the *input* side of things. (Stuck is not the right term... nothing has been attempted yet, and I haven't gotten around to looking at the problem since.)

There's actually a solution for this: there should be *no console= parameters*, which will resort to use the `/chosen/stdout` (IIRC) FDT node to select the appropriate console... Except that this is not being provided correctly because of... reasons... (not a NixOS issue).

This is uh... a bit of a mess.

I *don't know* what should be done here. There isn't a clean fool-proof existing solution.
