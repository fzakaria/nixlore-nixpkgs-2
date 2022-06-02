From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Thu, 02 Jun 2022 12:52:32 +0000
Message-ID: <175128.rc887916885@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884435778@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884435778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r887916885
X-GitHub-Login: davidak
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

> at this point that it should be something like "add your preferred dd flags ..."

we can't do that. we have to make sure our documentation works. if people use wrong flags and it fails, they will blame our project. "i just followed the documentation"

Making sure that the data is actually written when the command finishes seems useful and more safe. So which parameter do add for that? (`conv=fsync` seems common, for linux)

```
       fdatasync
              physically write output file data before finishing

       fsync  likewise, but also write metadata

       dsync  use synchronized I/O for data

       sync   likewise, but also for metadata
```

so, what is "synchronized I/O"?

>"Synchronized" in the O_SYNC sense tells you that the syscall won't return until the data is actually persisted to hardware.

https://stackoverflow.com/a/42591631

So i don't understand the difference between `conv=fdatasync` and `conv=sync`

maybe the parameter names and man page is not very good

@samueldr do you have an opinion which option we should use?

on macOS, most instructions don't have sync. they call it manually https://github.com/raspberrypi/documentation/pull/1513/commits/2fc8e0441de9e7dc26b65961916a9bdf4bf3dacd

here they eject the disk afterwards. maybe that makes also sure it's all written?

https://apple.stackexchange.com/a/100458
