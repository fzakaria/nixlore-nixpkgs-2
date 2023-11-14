From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 14:21:05 +0000
Message-ID: <260241.rc1392658901@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1391770660@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1391770660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392658901
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -325,9 +337,18 @@ def main() -> None:
> [...]
> -            print("could not sync @efiSysMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
> +            print("could not sync @bootMountPoint@: {}".format(os.strerror(rc)), file=sys.stderr)
> +
> +        if "@bootMountPoint@" != "@efiSysMountPoint@":
> +            # Cleanup any entries in ESP if xbootldrMountPoint is set.
> +            # If the user later unsets xbootldrMountPoint, entries in XBOOTLDR will not be cleaned up
> +            # automatically, as we don't have information about the mount point anymore.
> +            cleanup_esp()

Ok that's a good catch that I didn't notice. At the very least, cleanup_esp() should then be inside install_bootloader() not here. I'll make that change.

Let's move the conversation from the other comment here. What do you have in mind when you say "something in the backend"? On my system, because of systemd auto mounting, the actual `/efi` and `/boot` are not even mounted until those partitions are accessed:
```bash
λ cat /proc/mounts | grep -E 'efi|boot'
efivarfs /sys/firmware/efi/efivars efivarfs rw,nosuid,nodev,noexec,relatime 0 0
systemd-1 /boot autofs rw,relatime,fd=157,pgrp=1,timeout=120,minproto=5,maxproto=5,direct,pipe_ino=4420 0 0
systemd-1 /efi autofs rw,relatime,fd=158,pgrp=1,timeout=120,minproto=5,maxproto=5,direct,pipe_ino=4422 0 0
```
So the partition check I had in mind will first need to trigger a mount before it can check the partition id. Maybe you can think of a simpler test?
