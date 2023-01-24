From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Tue, 24 Jan 2023 03:06:42 +0000
Message-ID: <201677.c1401337250@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1401337250
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this trying to bring up a NixOS install using QEMU/UTM -- loosely following the process from the Makefile in https://github.com/mitchellh/nixos-config, which generally follows the manual with some automation as well.

I'm able to successfully run `nixos-install`, but can't `nixos-rebuild` without hitting this. If I try to add `NIXOS_INSTALL_BOOTLOADER=1` to the install phase, I then still have issues with my first run of `nixos-rebuild switch`, since `/boot` only exists in `/mnt/boot`, and mounting the boot partition twice doesn't seem to work correctly (and feels a little hacky besides). I haven't tried running an older install image to make this work, but it does seem like it'd be good to allow for UEFI virtualized instead of falling back to grub, which I assume is the only current path forward for this virtualization use case.
