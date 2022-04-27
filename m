From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 01:43:22 +0000
Message-ID: <170528.rc859303570@nixpkgs.nixlore.dev>
In-Reply-To: <170528.patch.059427718385@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.patch.059427718385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859303570
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -435,6 +412,31 @@ in {
> [...]
> +      ./rpi-cm4/0002-Revert-nvme-Correct-the-prps-per-page-calculation-me.patch
> +      ./rpi-cm4/0003-usb-xhci-brcm-Make-driver-compatible-with-downstream.patch
> +      ./rpi-cm4/0004-drivers-bcm283x-don-t-explicitly-disable-init.patch
> +      ./rpi-cm4/0005-drivers-bcm283x-allow-to-spawn-any-PL011-UART.patch
> +      ./rpi-cm4/0006-nvme-improve-readability-of-nvme_setup_prps.patch
> +      ./rpi-cm4/0007-nvme-Use-pointer-for-CPU-addressed-buffers.patch
> +      ./rpi-cm4/0008-nvme-translate-virtual-addresses-into-the-bus-s-addr.patch
> +    ];

That won't do, NixOS is shipping mainline or "accepted-to-be-mainlined" U-Boot. By "accepted-to-be-mainlined" I mean patches that are already in master and cleanly applies on the latest version.

With that said, it's not like I'm a purist in all forms. The rebased patch set would be acceptable in Tow-Boot, where *functionality* is preferred over staying true to stock. (Hinting at a way forward for the fixes.)

If/when they end-up accepted, the story would be different, and we would refer to the upstream `mbox` or git revisions.

I guess we should comb through the more recent patches see if there's a new alternative written-up to fix the underlying problem.
