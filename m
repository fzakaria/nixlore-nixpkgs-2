From: "udf" <udf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Mon, 22 Jul 2024 00:14:52 +0000
Message-ID: <162435.c2241831667@nixpkgs.nixlore.dev>
In-Reply-To: <162435@nixpkgs.nixlore.dev>
References: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435#issuecomment-2241831667
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've automated this in my setup by making a derivation that runs the commands to populate the firmware from the sdcard's installer module:

`sd-image-firmware.nix`:
```nix
{ pkgs, callPackage, stdenv }:

let
  sdImageDrv = (callPackage "${pkgs.path}/nixos/modules/installer/sd-card/sd-image-aarch64.nix" { });
in
stdenv.mkDerivation {
  name = "sd-image-firmware";
  buildCommand = ''
    mkdir firmware
    ${sdImageDrv.sdImage.populateFirmwareCommands}
    mkdir -p $out
    mv firmware $out/firmware
  '';
}
```

And then I have the firmware be updated (if it's changed) on every configuration rebuild via an activation script (also remember to mount the firmware partition):

`configuration.nix`:
```nix
{ pkgs, lib, ... }:
let
  sdImageFirmware = (pkgs.callPackage ./packages/sd-image-firmware.nix {});
in
{
...
  # Assuming this is installed on top of the disk image.
  fileSystems = {
    "/boot/firmware" = {
      device = "/dev/disk/by-label/FIRMWARE";
      fsType = "vfat";
    };
    ...
  };

  system.activationScripts = {
    updateFirmware = ''
      if [ "$(cat /boot/firmware/src.path 2>/dev/null || true)" != "${sdImageFirmware}" ]; then
        echo Updating firmware from ${sdImageFirmware}
        ${pkgs.rsync}/bin/rsync -rv "${sdImageFirmware}/firmware/" /boot/firmware/ && \
        echo -n "${sdImageFirmware}" > /boot/firmware/src.path
      fi
    '';
  };
...
}
```

-----

Directly calling `sd-image-aarch64.nix` is maybe not the right way to do it, but I didn't find an easy way to access it in the nixpkgs set. Additionally, having it run on each rebuild is a bit excessive, though I do write the source path to `/boot/firmware/src.path` to prevent running rsync every time.
