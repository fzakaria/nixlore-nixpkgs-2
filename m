From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "kvm version too old" when building disk image for aarch64
Date: Sat, 18 Dec 2021 13:35:24 +0000
Message-ID: <151157.c997203518@nixpkgs.nixlore.dev>
In-Reply-To: <151157@nixpkgs.nixlore.dev>
References: <151157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151157#issuecomment-997203518
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can take a stab at this. I don't think there's really any one maintainer of this file anyway :)

I'm able to build this fine on a remote `aarch64` builder. I had to modify the configuration slightly, but I never saw the issue you're describing.

Here is the one I used:
```nix
{ pkgs ? import <nixpkgs> { system = "aarch64-linux"; } }:

import (pkgs.path + "/nixos/lib/make-disk-image.nix") {
  inherit pkgs;
  inherit (pkgs) lib;

  partitionTableType = "efi";

  config = (import (pkgs.path + "/nixos/lib/eval-config.nix") {
    system = "aarch64-linux";
    modules = [
      ({ pkgs, lib, ... }: {
        config = {
          boot.loader.systemd-boot.enable = true;

          fileSystems = {
            "/" = {
              device = "/dev/vda1";
              fsType = "ext4";
            };
          };
        };
      })
    ];
  }).config;
}
```
What system are you building this on? Your listed system is `x86_64-linux`, so you're using a remote builder for this, I assume? Does it have a working kvm setup?
