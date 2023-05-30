From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Tue, 30 May 2023 17:33:24 +0000
Message-ID: <122130.c1568815007@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-1568815007
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while it won't be "optimal", try adding <nixpkgs/nixos/modules/profiles/all-hardware.nix> to your imports.

@samueldr

I did a somewhat painful manual bisect process of all the kernel modules in `all-hardware.nix` and found that I only require these 3 in `availableKernelModules` to get a successful USB boot on my Pi4:
```nix
boot.initrd.availableKernelModules = [
        "uas"
        "pcie-brcmstb"
        "reset-raspberrypi"
      ];
```
EDIT: Not sure if this makes a difference of the top of my head, but I'm booting from a compressed BTRFS subvolume, so this could also be pulling in other kernel modules
```nix
boot.initrd.kernelModules = ["zstd" "btrfs"];
```
EDIT2: And for some reason it stops working if I use the rpi 4 kernel (`boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi4` or what have you), and a more recent kernel than default is required by the nixos-hardware rpi4 module. ¯\\\_(ツ)_/¯
