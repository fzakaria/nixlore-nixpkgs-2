From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.efi.efiSysMountPoint doesn't work as expected
Date: Mon, 21 Jun 2021 23:06:35 +0000
Message-ID: <127727.c865401120@nixpkgs.nixlore.dev>
In-Reply-To: <127727@nixpkgs.nixlore.dev>
References: <127727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127727#issuecomment-865401120
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRUB should be installing to the EFI mountpoint:

 - https://github.com/NixOS/nixpkgs/blob/9332bcad1813a87d7cd51e94dd9fd4a4aa11093c/nixos/modules/system/boot/loader/grub/install-grub.pl#L717

Maybe we should have a UEFI test that uses the efi system mount point feature to validate this. I have not verified whether it works or not.

I'm interested in hearing more details about your setup and what you are observing.

* * *

I thought systemd-boot required boot entries to live on the ESP. 

> systemd-boot loads boot entry information from the EFI system partition (ESP), [...], as well as from the Extended Boot Loader partition if it exists (usually mounted to /boot/).

 - https://www.freedesktop.org/software/systemd/man/systemd-boot.html

Looks like it can do something else too.

* * *

> Boot loaders should go into boot.loader.efi.efiSysMountPoint and the kernels etc. should go into /boot/ (or, even better, a user-specified location)

User-specified would be helpful. Defaulting to `/boot` would probably keep the current behaviour, but such a change would need to be studied carefully, considering each bootloader config handles installing boot files independently.
