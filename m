From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Sat, 22 Oct 2022 18:12:24 +0000
Message-ID: <123725.c1287872759@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287872759
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be willing to build a fresh SD image and give that a try? - @Majiir 

I would be willing to give it a try, yes. I'll get back to you in a few days once I have a new spare SD card to use. To make sure I'm clear on the process:

1. Grab https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image.aarch64-linux, `dd` onto SD, and boot
2. `git clone https://github.com/Majiir/btpi` and `cd btpi`
3. `nixos-rebuild --flake '.#btpi'`

Or, would I just do step 2 (on an existing NixOS system) and `nix-build --flake '.#btpi-sd'` and then `dd` output (where does the output go?) onto SD and boot? Excuse my lack of understanding there, but does `/etc/nixos/configuration.nix` get populated when building an SD image this way?

Of note, I am not using the SD image to get NixOS on my Pi. I used the aarch64 minimal installer (specific version `nixos-minimal-22.11pre409157.da6a05816e7-aarch64-linux.iso`, though I don't know how to find the build on Hydra) that I wrote to a USB flash drive. I wrote Tow-Boot (the `shared.disk-image.img` from `raspberryPi-aarch64-2021.10-005`) on the SD card for UEFI booting. From there, I installed NixOS onto a SSD (also connected via USB). Do you think it's possible that the differences in our observed behavior are because I'm not using the SD image and you are? I suppose we might find out when I give the SD image route a try myself.
