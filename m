From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 16 Oct 2023 16:57:46 +0000
Message-ID: <241534.c1764896962@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1764896962
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to migrate from `boot.loader.raspberryPi` to `boot.loader.generic-extlinux-compatible` (via the Raspberry Pi 4 module in `nixos-hardware`). I think I've got the dtparams -> device tree overlay solved, but it looks like the system keeps booting into the last generation that uses `boot.loader.raspberryPi`; what is the migration path here? I do see new entries in `/boot/extlinux/extlinux.conf`, and also the old ones from a couple of days ago before I made the aforementioned changes. This is all a bit of a pain.

On rPi, the actual bootloader is located on the first SD card partition. `generic-extlinux` only generates `/boot/extlinux/extlinux.conf` which is loaded by bootloader on `/dev/mmcblk0p1` that is typically not mounted and even if it was we don't have an update mechanism for its contents (i.e. no automatic updates of `/boot/firmware`).

You have several options how to fix this
- Build a new SD image and grab firmware directory from there
- Manually mount the partition and re-do `populateFirmwareCommands` from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L22 (provided you are on `aarch64`)
- Figure out a firmware updater that would do it automagically :smiley:

The last one would be really neat.

If `sd-image<...>.nix` is imported you have access to `config.sdImage.populateFirmwareCommands` but it isn't a derivation, it looks like it could be turned into one and the image builder would just `cp` the output into place.

At that point you could just grab that using something like
```
nix-build '<nixpkgs/nixos>' -A config.sdImage.populateFirmwareCommands -I nixos-config=..
```
and it could also be used by the update mechanism. I can help with all this I think.

Edit: this was actually previously done by https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix#L146
