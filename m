From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 14:32:08 +0000
Message-ID: <175128.rc884890669@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884435778@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884435778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884890669
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +## Creating bootable USB flash drive from a Terminal on Linux {#sec-booting-from-usb-linux}
> +
> +First, make sure all partitions on the device are properly unmounted. Then use
> +the `dd` utility to write the image to the USB flash drive:
> +
> +```ShellSession
> +sudo umount /dev/sdX*
> +sudo dd if=<path-to-image> of=/dev/sdX bs=4M

FWIW Busybox's `dd` supports `conv=fsync` but not `oflag`.

Would a standalone `sync` command suffice?
