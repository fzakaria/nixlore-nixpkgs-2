From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 17:46:59 +0000
Message-ID: <175128.rc884304055@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884304055
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +
> +## Creating bootable USB flash drive from a Terminal on Linux {#sec-booting-from-usb-linux}
> +
> +First, make sure all partitions on the device are properly unmounted. Then use
> +the `dd` utility to write the image to the USB flash drive:
> +
> +```ShellSession
> +sudo bash -c 'for p in /dev/sdX*; do umount $p; done'

```suggestion
sudo umount /dev/sdX*
```

Rationale:

```
~ $ mount | grep /dev/sdb
/dev/sdb2 on /mnt type ext4 (rw,relatime)
/dev/sdb1 on /mnt2 type ext4 (rw,relatime)

~ $ sudo umount /dev/sdb*
umount: /dev/sdb: not mounted.
umount: /dev/sdb3: not mounted.

~ $ mount | grep /dev/sdb

~ $
```
