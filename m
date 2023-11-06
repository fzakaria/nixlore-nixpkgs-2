From: "plmercereau" <plmercereau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Mon, 06 Nov 2023 15:04:51 +0000
Message-ID: <216886.c1795037501@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1795037501
X-GitHub-Login: plmercereau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I wrote a small example that works on my end with flakes: https://github.com/plmercereau/nixos-pi-zero-2
What it does (and doesn't):
- when using the unstable channel, there is no need to use the `cp bcm2837 ...` thing. It works as is, as long as the add these lines for enabling the wifi:
```nix
  hardware.enableRedistributableFirmware = lib.mkForce false;
  hardware.firmware = [pkgs.raspberrypiWirelessFirmware];
```
- for the swap issue, I preferred the option to build the system in another machine. I used `deploy-rs`, but I am sure it would work with `nixos-rebuild --target-host` too
- Still couldn't find a way to use `boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi3`...
