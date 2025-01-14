From: "gk5885" <gk5885@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 14 Jan 2025 16:22:32 +0000
Message-ID: <260754.c2590433060@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2590433060
X-GitHub-Login: gk5885
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > What image do you write onto the nvme with the use of rpi-imager? Is it the sdcard image produced by .#nixosConfigurations.bramble-test-5.config.system.build.sdImage?
> 
> Yes, you can write that to an NVMe drive and it'll boot as is.

Yes, that's exactly what I did as well.  I just used that image with the rpi imager and chose the NVMe device as the storage device.

> 
> > Do you later resize your partitions to fill the nvme?
> 
> The SD image setup is made to [do this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix#L289) so you shouldn't have to.

FWIW, unless I'm mistaken, `raspberry-pi-nix` forked `sd-image.nix`, so it's actually [this](https://github.com/nix-community/raspberry-pi-nix/blob/master/sd-image/sd-image.nix) that's building the image.

The one thing to note here is that this sets `label: dos` when it calls `sfdisk` so you get an MBR partition table, which means your partitions on the NVMe drive will max out at 2TiB.  `sfdisk` supports GPT, so if you are trying to use this with a bigger drive you could probably just change that (line 206).  I haven't tried it though.
