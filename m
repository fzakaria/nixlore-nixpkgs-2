From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1-init: Add multi-device btrfs wait (closes #32588)
Date: Tue, 13 Feb 2024 05:40:14 +0000
Message-ID: <125711.c1940459834@nixpkgs.nixlore.dev>
In-Reply-To: <125711@nixpkgs.nixlore.dev>
References: <125711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125711#issuecomment-1940459834
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 23.11 supports using a systemd based initrd which also seems to support populating `/etc/udev/rules.d` via `services.udev.packages` . `btrfs-progs` contains udev rules that do the same thing as this PR but integrates nicely with udev. I think we should be using `boot.initrd.supportedFilesystems` to populated `services.udev.packages` with `btrfs-progs` when `btrfs` is enabled in the initrd. 

For non-systemd initrd's we should still do something; either add the udev rules verbatim or merge this PR. I think having a VM test would be very useful; in my testing I'm still having trouble getting multi-device btrfs systems to mount consistently in stage-1. That said I have not experienced this issue much outside of Qemu VM tests (but I've also switched to using a systemd initrd so perhaps that avoids this race condition).

Similar issue in dracut based initrd; https://github.com/dracutdevs/dracut/issues/947
