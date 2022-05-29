From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 17:08:28 +0000
Message-ID: <175128.rc884299895@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884184569@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884184569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884299895
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
>  ```
> -Using the \'raw\' `rdiskN` device instead of `diskN` completes in
> +Be careful to replace `sdX` with the correct device! You can use the `lsblk`
> +command to get a list of block devices and their sizes.
> +
> +## Creating bootable USB flash drive from Terminal on macOS {#sec-booting-from-usb-macos}
> +
> +Use the `dd` utility to write the image to the USB flash drive. Unmount the disk before.

to test if unmounting is needed, i have created 3 fat partitions on a usb drive, mounted them in my file browser (elementary Files, which use GVFS), created some folders and copied some files, then used dd to write the image, the partitions where still mounted and i was able to copy files, but unmounting takes very long... then i see only one partition (the first), i can mount it again, but all files copied after the dd are messed up

![Screenshot from 2022-05-29 18-56-43](https://user-images.githubusercontent.com/91113/170882256-b5acd2f3-7f2d-4e52-87d9-0bf92bf024ff.png)

GNOME Files still shows the old partitions before the dd

when disconnecting the drive and plugging it back in, it looks correct. so the dd should work without unmounting, but your programs will be confused about the mounted partitions and you probably loose data copied there into the void

i add instructions to unmount
