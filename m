From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 15:03:21 +0000
Message-ID: <175128.rc884284965@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884184474@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884184474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884284965
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
> +
> +## Creating bootable USB flash drive from Terminal on macOS {#sec-booting-from-usb-macos}
> +
> +Use the `dd` utility to write the image to the USB flash drive. Unmount the disk before.
> +
> +```ShellSession
> +diskutil unmountDisk diskX
> +sudo dd if=<path-to-image> of=/dev/rdiskX bs=1m

`1m` is correct for macOS dd. dd from gnu uses `1M`

i did not change that command, so it should work well. not sure if we can safely remove the `bs`
