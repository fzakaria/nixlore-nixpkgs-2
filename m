From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 11:39:11 +0000
Message-ID: <175128.rc884735109@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884436286@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884436286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884735109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +the `dd` utility to write the image to the USB flash drive:
> +
> +```ShellSession
> +sudo umount /dev/sdX*
> +sudo dd if=<path-to-image> of=/dev/sdX bs=4M
> +```
> +
> +Be careful to replace `sdX` with the correct device! You can use the `lsblk`

Maybe this could be just:

```
# This command will print all disks.
# Identify your installation device name from this list i.e. by looking at the storage size and use it in the commands below.
# WARNING: if you pick the wrong device you may override important data.
$ lsblk 
```
