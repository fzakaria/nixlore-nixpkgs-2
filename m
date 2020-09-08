From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/raspberrypi-builder: fix cross using buildPackages"
Date: Tue, 08 Sep 2020 21:29:43 +0000
Message-ID: <97462.c689146301@nixpkgs.nixlore.dev>
In-Reply-To: <97462@nixpkgs.nixlore.dev>
References: <97462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97462#issuecomment-689146301
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this! This looks okay - it does mean you can't cross-compile a sd-image and use boot.loader.raspberryPi.enable, but this is the case for most of the boot.loader.* anyway. To cross-compile an sd-image, we'll have to do something like this:

```
{ pkgs, lib, config, modulesPath, ... }:

let
  raspberrypi-conf-builder =
    import (modulesPath + "/system/boot/loader/raspberrypi/raspberrypi-builder.nix") {
      pkgs = pkgs.buildPackages;
      raspberrypifw = pkgs.raspberrypifw;
      configTxt = pkgs.writeText "config.txt" (''
        kernel=kernel.img
        initramfs initrd followkernel
      '' + config.boot.loader.raspberryPi.firmwareConfig);
    };
in {
  imports = [ (modulesPath + "/installer/cd-dvd/sd-image.nix") ];

  sdImage.populateFirmwareCommands = "${raspberrypi-conf-builder} -c ${config.system.build.toplevel} -d firmware";
}
```
