From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sun, 21 Apr 2024 18:05:03 +0000
Message-ID: <260754.c2068151093@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2068151093
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess it can be made to create RPi5 images quite easily.
> > Personal opinion: `nixos-generators` are needlessly complicated and unwieldy layer over an already needlessly complicated functions in `nixpkgs`.
> 
> @WizardUli I just saw that you updated your config to build a Pi 5 image. This looks indeed a lot more straight-forward and understandable that going the nixos-generators route. Thanks. Do you have link to a blog post that explains your basic steps? Why run VMs, why in two VM steps, what are those other apps your using? Why qow2? etc...

I have not updated my config to build a Pi 5 image. I said that it **can** be _made_ (as in _modified_/_updated_) to build a Pi 5 image.

The installation is split into two steps because unfortunately the **systemd-boot**'s (which is what I'm using at the moment) install script requires running on target's architecture. It could be rewritten to be generic and or I could also try using grub.
Anyway, notice that:

- bootloader installation runs under `rpiSys.pkgs.vmTools.runInLinuxVM` where rpiSys is a derivation representing target's system so its `.pkgs` are `aarch64-linux` and the `runInLinuxVM` is emulated and hopelessly slow.
- I tried leaving the first step under (binfmt) emulation too, but `nixos-install` calls `nix-env --set` which for some reason totally exploded in RAM usage under emulation... like 64G RAM full and swapping heavily. So I run it under `pkgs.vmTools.runInLinuxVM` where `pkgs` are native pkgs passed in from top. (they deserve to be renamed to nativePkgs)

I've seen people doing nix store and closure copying magic manually without `nixos-install` (which is mostly just calling the `nix-env --set`) but most of them were doing some things after the first boot which as you can observe is not necessary at all.

I want to simplify it further by removing `nixos-install` and play with `nix-env` myself (which is still reasonably high level command)
I also want to look at installing systemd-boot without emulation. Only after that there will be a blog.

I'm also not interested at all at using uboot (or for f'sake native raspberry bootloader which doesn't even support boot entries so whole NixOS concept of booting to a previous/different configuration goes out of window).
For anyone trying my image builder I want to reiterate that you need change some settings at the first boot if you are using the UEFI in my image... https://github.com/pftf/RPi4/issues/253
Workaround is to use a separate SD card for that UEFI image (and you can then remove it from my image builder since you are going to be using the one on the separate SD card).

qcow2 is inconsequential. Anything compressed is OK. Since the VM runs are derivations and that image is their input/output cached in a nix store, you don't want it to be uncompressed. Same goes for the final image. It's zstd compressed in order not to take precious disk space.
