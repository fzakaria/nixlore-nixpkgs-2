From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Wed, 01 Mar 2023 11:24:24 +0000
Message-ID: <179701.c1449936581@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1449936581
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure where I would update that nixos configuration after creating the image on the SD card as described in the guide?

So normally you would be able to modify the Nixos configuration on the SD image on the Pi itself, but in this case the lack of display output is preventing that. You could try and SSH in, but that would require a SSH server up and running as well as a network connection -- which might require WiFi authentication if you don't have an easily available ethernet connection -- which also requires a configuration change. It's the chicken and the egg!

Fortunately we can pre-compile a custom SD image instead of having to modify it on the Pi directly.

Basically what the default SD image is building is defined here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix

You can build this yourself with:
```
$ git clone git@github.com:NixOS/nixpkgs.git
$ cd nixpkgs
$ nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix -A config.system.build.sdImage
```

So if you modify `nixos/modules/installer/sd-card/sd-image-aarch64.nix` to add `boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi4;` I (hope) this image would work.

> This is my maiden voyage with NixOS. I use nix for packages on my Macs, but I've never used NixOS before. The Pi is working with Raspbian. But I bought it for tinkering. :)

Glad to hear it it :-)

The reason I ask about your familiarity with nixos is it's also possible to define such an image in your own nixos configuration. My example, using [Nix flakes](https://www.tweag.io/blog/2020-05-25-flakes/), is [here](https://github.com/RyanGibb/nixos/blob/e2fc601d28b5f935c3d56ea1554cccbfcd95567b/hosts/rasp-pi/) with this [fix](https://github.com/RyanGibb/nixos/blob/e2fc601d28b5f935c3d56ea1554cccbfcd95567b/hosts/rasp-pi/hardware-configuration.nix#L20). I also have an SSH server, authenticated keys, and WiFi connections authenticated through this. But given that this is your first system I would just try the above initially.
