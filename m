From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sun, 05 May 2024 04:18:33 +0000
Message-ID: <188719.c2094575860@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-2094575860
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A (very hacky) solution to this is to build libedgetpu using docker+bazel method, then push the built binary as "`libedgetpu-bin`" to frigate. Seems to work^1 for nixpkgs-unstable.

Steps:

1. Get latest commit from google-coral/libedgetpu ([e35aed1](https://github.com/google-coral/libedgetpu/commit/e35aed18fea2e2d25d98352e5a5bd357c170bd4d))
2. Have docker installed
3. Edit `Makefile`, set `SHELL` to just "bash"
4. Follow the [build instructions](https://github.com/google-coral/libedgetpu?tab=readme-ov-file#bazel--docker-recommended)
5. Copy `out/.../libedgetpu.so.1` someplace
6. Use the package from spoiler below (it basically copies prebuilt library and creates udev rules
7. Add it to Frigate systemd service in a very similar way as above in the thread, but this time `libusb` also goes into `LD_LIBRARY_PATH`.

libedgetpu-bin pkg
```nix
{
  stdenv,
}:

stdenv.mkDerivation {
  src = ./libedgetpu.so.1.0;

  pname = "libedgetpu";
  version = "whatever";

  dontBuild = true;
  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/lib
    cp $src $out/lib/libedgetpu.so.1.0
    ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
    mkdir -p $out/lib/udev/rules.d

    cat >> $out/lib/udev/rules.d/99-edgetpu-accelerator.rules <<EOF
    SUBSYSTEM=="usb",ATTRS{idVendor}=="1a6e",ATTRS{idProduct}=="089a",GROUP="plugdev"
    SUBSYSTEM=="usb",ATTRS{idVendor}=="18d1",ATTRS{idProduct}=="9302",GROUP="plugdev"
    EOF
  '';
}
```
Frigate systemd config
```nix
{ pkgs, lib, ... }:
{
  services.frigate.settings.detectors.coral = {
    type = "edgetpu";
    device = "usb";
  };

  systemd.services.frigate.environment.LD_LIBRARY_PATH = lib.makeLibraryPath [
    pkgs.libedgetpu-bin
    pkgs.libusb # libusb
  ];
  systemd.services.frigate.serviceConfig = {
    SupplementaryGroups = "plugdev";
  };

  services.udev.packages = [ pkgs.libedgetpu-bin ];
  users.groups.plugdev = { };
}

```
^1: "work" is defined as:
* Frigate launched without crashing.
* CPU usage and LA are way down.
* Frigate reports using coral.
* Coral detected me standing in the driveway.
* 30 minutes have passed and Frigate hasn't crashed.
