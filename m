From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Sun, 01 May 2022 19:08:17 +0000
Message-ID: <170460.c1114311748@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-1114311748
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem resolved in `makeInitrdNG`.
Netboot image size before PR - 846M, after PR - 747M.

Checking with this configuration:
```
{ pkgs, ... }:
let
  netboot = import (pkgs.path + "/nixos/lib/eval-config.nix") {
    modules = [
      (pkgs.path + "/nixos/modules/installer/netboot/netboot-minimal.nix")
    ];
  };

in {
  boot.loader.grub.extraEntries = ''
    menuentry "Nixos - NetBoot" {
      linux ($drive1)/rescue-kernel init=${netboot.config.system.build.toplevel}/init ${toString netboot.config.boot.kernelParams}
      initrd ($drive1)/rescue-initrd
    }
  '';
  boot.loader.grub.extraFiles = {
    "netboot-kernel" = "${netboot.config.system.build.kernel}/bzImage";
    "netboot-initrd" = "${netboot.config.system.build.netbootRamdisk}/initrd";
  };
}

```
