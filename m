From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdcard: make firmware partition offset configurable
Date: Fri, 25 Jun 2021 20:30:55 +0000
Message-ID: <128082.c868817433@nixpkgs.nixlore.dev>
In-Reply-To: <128082@nixpkgs.nixlore.dev>
References: <128082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128082#issuecomment-868817433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included your proposed text changes.

> The designed way to handle this is to delete the `FIRMWARE` partition, if you're installing the firmware (U-Boot) imperatively after the fact.
> 
> It's only needed for the Raspberry Pi. If the filesystem label allowed it, it would have been named "Firmware for the Raspberry Pi family of hardware only"
> 
> Though really the plan is to stop relying on smushing the firmware hapazardly into a block device. Work is underway for that. Given that it is done in my off time, it's not progressing much, but that is what [Tow-Boot](http://tow-boot.org/) really is about.
> 
> With that said, we could add _yet another_ feature to the bespoke image builder. It might benefit those who build images with U-Boot already installed into the image...
> 
> Though really, a better solution for those users would be to also not add the useless `FIRMWARE` partition.

The tooling here right now is the de-facto in-nixpkgs standard to create a image that can be dd'ed to an sdcard. It's exposed as `config.system.build.sdImage`, and all the config options are in the `sdImage` namespace.

Adding an option to increase the gap, to make that sdcard image building framework usable for rk3399, while staying consistent with the current stayl isn't much of a code burden. 

I think in the long term, we should move the raspberrypi-firmware partition stuff to a `sdImage.raspberryPiFirmware` namespace - but that's probably part of a larger discussion on the interface, about how the profiles in nixpkgs are organized, and should maybe delayed until there's a stable interface used from things like [Tow-Boot](https://github.com/samueldr/Tow-Boot).

Right now, this is a minimal invasive fix for a problem to make the standard tooling more compatible, which is why I'd really like to see this merged. I can also change this PR to change the gap to 16MiB unconditionally if you prefer that over introducing the option ;-)
