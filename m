From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeatedly losing grub functionality under qemu
Date: Sat, 07 May 2022 10:27:16 +0000
Message-ID: <171938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171938
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've installed recent NixOS under qemu, and now for the second time had the system boot to a plain grub commandline. Even if this is my fault, it would be great for the system to be a bit more robust here.

First instance: I was able to find `grub.cfg` from the grub command line, and painstakingly copy out a menu entry to boot back into NixOS.

Second instance: `grub.cfg` was empty. I booted from the installer CD and saw `FSCK` files in `/boot`; one looked like `grub.cfg` and copying it back to `/boot/grub/grub.cfg` allowed booting again.

I'm not 100% certain, but chances are that this is due to me killing `qemu` without shutting down cleanly, with unflushed disk changes. But:

- Every single time, I ran `nixos-rebuild` cleanly to completion. Shouldn't the grub config generation step ensure writes are flushed? (E.g. by calling `sync(1)`?)
- Regardless of whether this is my fault, it'd be great if we could somehow make it less easy to "brick" your NixOS install -- I'd guess I'm not the only one toying with NixOS in such a fashion. And it's not an easy thing to recover from.

- I've now changed the `/mnt/boot` file system options to `sync`, hoping that helps.
- I can't say whether there's some particular issue with qemu's filesystem handling, and/or whether there's safer ways to run qemu than I am doing.
- I wonder whether `/mnt/boot` being a `vfat` file system plays into the brittleness here -- in the past I've always had `/mnt/boot` as some `ext` file system, which *seem* to have been more robust with respect to unclean shutdown.

Environment:
- NixOS installed from CDROM image as of roughly a week back; by now `nixos-version` says "21.11.337381.d4191fe35cb (Porcupine)"
- QEMU emulator version 6.2.0, running on macOS 12.3.1
- QEMU command line is `qemu-system-x86_64 -accel hvf -m 8192 -hda ~/nixos.img [... networking options]`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171938
