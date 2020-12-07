From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Mon, 07 Dec 2020 13:43:04 +0000
Message-ID: <106031.r546157948@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#pullrequestreview-546157948
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The manual fails to build. Derivation `/nix/store/bzs66hzyiqy64bdfal1nhgsawwyv0qga-nixos-manual-combined.drv` fails. Here's the code to reproduce (don't forget to enable flake-support - `--option experimental-features "flake nix-command"`)
```
((builtins.getFlake "github:jevankovich/nixpkgs/f2fs-image").lib.nixosSystem { modules = [
  ({ config, lib, pkgs, modulesPath, ... }: {
    imports = [
      (modulesPath + "/installer/cd-dvd/sd-image-raspberrypi4.nix")
    ];
    # Explicitly set the architecture
    nixpkgs.localSystem.system = "aarch64-linux";
    # Let's have a bigger boot size! I want to keep lots of boot configurations
    # and usually I have a /boot sized around 500-1000MB to be safe
    sdImage.bootSize = 768;
    # Enable UART for Raspberry Pi 4 so I won't have to connect it to a TV
    boot.kernelParams = [ "console=ttyAMA0,115200" "console=tty1" ];
  })
]; }).config.system.build.sdImage
```
