From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Wed, 15 Nov 2023 22:03:19 +0000
Message-ID: <173948.c1813333451@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1813333451
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the migration today by using `boot.loader.generic-extlinux-compatible.enable = true;`.

When you migrate you also have to clean the partition containing the `config.txt` (in my case `/boot/config.txt`) and copy the content from the firmware partition of the [image](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image.aarch64-linux) into the cleaned location. All I did after this `sudo nixos-rebuild --install-bootloader switch --flake .#<name>` and rebooted.
