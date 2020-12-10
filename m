From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extlinux doesn't install from nixos-rebuild
Date: Thu, 10 Dec 2020 08:19:28 +0000
Message-ID: <90182.c742361278@nixpkgs.nixlore.dev>
In-Reply-To: <90182@nixpkgs.nixlore.dev>
References: <90182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90182#issuecomment-742361278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `boot.loader.generic-extlinux-compatible.enable = true;` is what generates files in extlinux-compatible format. There's much more bootloaders than [syslinux/extlinux](https://wiki.syslinux.org/wiki/index.php?title=EXTLINUX) supporting this (u-boot, custom embedded bootloaders, pxelinux, ipxe, …), and various components use the builder, but install their own bootloader - so keeping the extlinux config file builder separate from the actual boot loader implementation makes a lot of sense.

In terms of bootloaders, nixpkgs ships various variants of uboot and ipxe, and also has a package for `syslinux` (which contains the `extlinux` binary too). It is added to our live CD isos in `nixos/modules/installer/cd-dvd/iso-image.nix`, which adds it to `nixos/lib/make-iso9660-image.nix`.

Nixpkgs currently has no tooling that "installs" extlinux into the bootloader of a x86 harddrive (at least none that I'm aware of).

cc @samueldr, cause he probably spent much more time with bootloaders than me ;-)
