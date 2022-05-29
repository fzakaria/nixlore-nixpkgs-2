From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 19:48:08 +0000
Message-ID: <175128.rc884316418@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884316418
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/installation/installing-usb.section.xml b/nixos/doc/manual/from_md/installation/installing-usb.section.xml
> @@ -1,35 +1,82 @@
> [...]
> -/dev/diskN (external, physical):
> -   #:                       TYPE NAME                    SIZE       IDENTIFIER
> -[..]
> -$ diskutil unmountDisk diskN
> -Unmount of all volumes on diskN was successful
> -$ sudo dd if=nix.iso of=/dev/rdiskN bs=1M
> +sudo umount /dev/sdX*
> +sudo dd if=&lt;path-to-image&gt; of=/dev/sdX bs=4M

It would be good to add the progress `status=progress`

https://wiki.archlinux.org/title/USB_flash_installation_medium#In_GNU/Linux

A lot of guides just suggest to use `cat` these days but there's some nuance to using `sudo` + `>` so I think `dd` is more straightforward
