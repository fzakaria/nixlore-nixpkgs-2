From: "celesrenata" <celesrenata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 14 Jan 2025 20:01:31 +0000
Message-ID: <260754.c2590995619@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2590995619
X-GitHub-Login: celesrenata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some time to fiddle around with @leo60228's work and am now able to bring y'all 3 new kernels!

The current VC6 drivers create a minor artifact 6.6.70+

* 6.6.70
  * Lightly tested
* 6.12.9
  * Lightly tested
* 6.13.0-rc7
  * Lightly tested

boot.nix
```nix
 config, lib, pkgs, ... }:
{
  config = {
    boot = {
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = false;
        grub.device = "nodev";
        grub.efiSupport = true;
      };
      supportedFilesystems = [ "ext4" "ntfs" "nfs" ];
      kernelPackages = let
        linux_rpi5_pkg = { stdenv, lib, buildPackages, fetchFromGitHub, perl, buildLinux, rpiVersion, ... } @ args:

        let
          # Stable (6.6.70)
          overlays = fetchFromGitHub {
            owner = "raspberrypi";
            repo = "firmware";
            rev = "9e65e647c2d8cb1453875c509bf6a730288b7491";
            hash = "sha256-d0P7qAZRPJvCMhw5BwJcT9IEreb7RInRD9HOoSQjOng=";
         };
          # Next (6.12.9+)
          #overlays = fetchFromGitHub {
          #  owner = "raspberrypi";
          #  repo = "firmware";
          #  rev = "0b1c37755f820948fed2f2223a07abd083093c4e";
          #  hash = "sha256-fmE7N6sjyCSbYyP2EGpxHn3dS8aa/ws4IpulKKHE8Jw=";
          #};
          # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
          modDirVersion = "6.6.70";
          tag = "rpi-6.6.y";
          #modDirVersion = "6.12.9";
          #tag = "rpi-6.12.y";
        in
        lib.overrideDerivation (buildLinux (args // {
          version = "${modDirVersion}-${tag}";
          inherit modDirVersion;
           # Kernel 6.6.70
          src = fetchFromGitHub {
            owner = "raspberrypi";
            repo = "linux";
            rev = "dfff38316c1284c30c68d02cc424bad0562cf253";
            hash = "sha256-Vz4o8GIObbF4fyKl5aKi4zJxjINMQjd5PsQPZ8Hprbw=";
          };        
          # Kernel 6.12.9
#          src = fetchFromGitHub {
#            owner = "raspberrypi";
#            repo = "linux";
#            rev = "a20d400dff3d1d3eb40a192fecff22a70d064b3e";
#            hash = "sha256-RCwMLkPbf755NQf0fVVgQovHmSAwU+q99P430eDYr8M=";
#          };
           # Kernel 6.13.0-rc7
#          src = fetchFromGitHub {
#            owner = "raspberrypi";
#            repo = "linux";
#            rev = "c807724f29160ce9b043f6c870ba234c1691e373";
#            hash = "sha256-GFAeJoGgS0wEp+cI5RIrNX+bWm52akkESynuK2S7JuQ=";
#          };   
          defconfig = {
            "1" = "bcmrpi_defconfig";
            "2" = "bcm2709_defconfig";
            "3" = if stdenv.hostPlatform.isAarch64 then "bcmrpi3_defconfig" else "bcm2709_defconfig";
            "4" = "bcm2711_defconfig";
            "5" = "bcm2712_defconfig";
          }.${toString rpiVersion};
       
          features = {
            efiBootStub = false;
          } // (args.features or {});
       
          extraMeta = if (rpiVersion < 3) then {
            platforms = with lib.platforms; arm;
            hydraPlatforms = [];
          } else {
            platforms = with lib.platforms; arm ++ aarch64;
            hydraPlatforms = [ "aarch64-linux" ];
          };
        } // (args.argsOverride or {}))) (oldAttrs: {
          postConfigure = ''
            # The v7 defconfig has this set to '-v7' which screws up our modDirVersion.
            sed -i $buildRoot/.config -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
            sed -i $buildRoot/include/config/auto.conf -e 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION=""/'
          '';
          postBuild = ''
            mkdir -p $out/arch/arm64/boot/dts/overlays
            mkdir -p $out/dtbs/overlays
            cp -r ${overlays}/boot/overlays/* $out/arch/arm64/boot/dts/overlays/
            cp -r ${overlays}/boot/overlays dtbs/
            cp -r ${overlays}/boot/overlays $out/dtbs
          '';
        
          # Make copies of the DTBs named after the upstream names so that U-Boot finds them.
          # This is ugly as heck, but I don't know a better solution so far.
          postFixup = ''
            dtbDir=${if stdenv.isAarch64 then "$out/dtbs/broadcom" else "$out/dtbs"}
            rm $dtbDir/bcm283*.dtb
            copyDTB() {
              cp -v "$dtbDir/$1" "$dtbDir/$2"
            }
          '' + lib.optionalString (lib.elem stdenv.hostPlatform.system ["armv6l-linux"]) ''
            copyDTB bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero.dtb
            copyDTB bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero-w.dtb
            copyDTB bcm2708-rpi-b.dtb bcm2835-rpi-a.dtb
            copyDTB bcm2708-rpi-b.dtb bcm2835-rpi-b.dtb
            copyDTB bcm2708-rpi-b.dtb bcm2835-rpi-b-rev2.dtb
            copyDTB bcm2708-rpi-b-plus.dtb bcm2835-rpi-a-plus.dtb
            copyDTB bcm2708-rpi-b-plus.dtb bcm2835-rpi-b-plus.dtb
            copyDTB bcm2708-rpi-b-plus.dtb bcm2835-rpi-zero.dtb
            copyDTB bcm2708-rpi-cm.dtb bcm2835-rpi-cm.dtb
          '' + lib.optionalString (lib.elem stdenv.hostPlatform.system ["armv7l-linux"]) ''
            copyDTB bcm2709-rpi-2-b.dtb bcm2836-rpi-2-b.dtb
          '' + lib.optionalString (lib.elem stdenv.hostPlatform.system ["armv7l-linux" "aarch64-linux"]) ''
            copyDTB bcm2710-rpi-zero-2.dtb bcm2837-rpi-zero-2.dtb
            copyDTB bcm2710-rpi-3-b.dtb bcm2837-rpi-3-b.dtb
            copyDTB bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-a-plus.dtb
            copyDTB bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-b-plus.dtb
            copyDTB bcm2710-rpi-cm3.dtb bcm2837-rpi-cm3.dtb
            copyDTB bcm2711-rpi-4-b.dtb bcm2838-rpi-4-b.dtb
          '';
        } // (args.argsOverride or {}));
      linux_rpi5 = pkgs.callPackage linux_rpi5_pkg{
        kernelPatches = with pkgs.kernelPatches; [
          bridge_stp_helper
          request_key_helper
        ];
        rpiVersion = 5;
      };
    in
      pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor linux_rpi5);
      # Currently do not build for 6.12.
      # initrd.kernelModules = [ "8821au" ];
      # extraModulePackages = with config.boot.kernelPackages; [ rtl8821au ];
      kernelParams = [ "8250.nr_uarts=11" "console=ttyAMA10,9660" "console=tty0" "usbhid.mousepoll=0" ];
      kernelModules = [ "uinput" ];
    };
    zramSwap.enable = true;
  };
}
```
configuration.nix
```nix  hardware = {
    deviceTree = {
      enable = true;
      filter = "*rpi-5-*.dtb";
    };
  };
```
