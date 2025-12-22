From: "k4lipso" <k4lipso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Mon, 22 Dec 2025 13:17:58 +0000
Message-ID: <111012.c3682064837@nixpkgs.nixlore.dev>
In-Reply-To: <111012@nixpkgs.nixlore.dev>
References: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012#issuecomment-3682064837
X-GitHub-Login: k4lipso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get a 3.5" tft screen (one like this https://www.lcdwiki.com/3.5inch_RPi_Display) working on a raspberry pi 3b. 

What i did to get it going:

I overwrite `sdImage.populateFirmwareCommands` provided by `nixos/modules/installer/sd-card/sd-image-aarch64.nix` to:
- use custom config.txt
- copy device tree overlays provided by `pkgs.device-tree_rpi.passthru.overlays` to `/firmware/overlays`

Add a `hardware.deviceTree` overlay like this:
```nix
hardware = {
  deviceTree = {
    enable = true;
    filter = "bcm2710-rpi-3-b.dtb";
    overlays = [
      {
        name = "piscreen-overlay";
        dtboFile = "${config.boot.kernelPackages.kernel}/dtbs/overlays/piscreen.dtbo";
      }
    ];
  };
};
``` 

With this configs i see bootscreen + working i3 window manager.

My full config is this:
```nix
rpi = nixpkgs.lib.nixosSystem {
  system = "aarch64-linux";
  specialArgs.inputs = inputs;
  modules = [
    "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
    inputs.nixos-hardware.nixosModules.raspberry-pi-3
    ( { config, ... }: {
      environment.systemPackages = with pkgs; [
        libraspberrypi
        raspberrypi-eeprom
      ];

      sdImage = pkgs.lib.mkForce {
        compressImage = false;
        populateFirmwareCommands =
          let
            configTxt = pkgs.writeText "config.txt" ''
            [pi3]
            kernel=u-boot-rpi3.bin
            hdmi_force_hotplug=1
            [pi02]
            kernel=u-boot-rpi3.bin
            [pi4]
            kernel=u-boot-rpi4.bin
            enable_gic=1
            armstub=armstub8-gic.bin
            # Otherwise the resolution will be weird in most cases, compared to
            # what the pi3 firmware does by default.
            disable_overscan=1
            # Supported in newer board revisions
            arm_boost=1
            [cm4]
            # Enable host mode on the 2711 built-in XHCI USB controller.
            # This line should be removed if the legacy DWC2 controller is required
            # (e.g. for USB device mode) or if USB support is not required.
            otg_mode=1
            [all]
            # Boot in 64-bit mode.
            arm_64bit=1
            # U-Boot needs this to work, regardless of whether UART is actually used or not.
            # Look in arch/arm/mach-bcm283x/Kconfig in the U-Boot tree to see if this is still
            # a requirement in the future.
            enable_uart=1
            # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
            # when attempting to show low-voltage or overtemperature warnings.
            # avoid_warnings=1
            # PiScreen:
            # For more options and information see
            # http://rptl.io/configtxt
            # Some settings may impact device functionality. See link above for details
            
            # Automatically load overlays for detected DSI displays
            display_auto_detect=1
            
            # Automatically load initramfs files, if found
            auto_initramfs=1
            
            # Enable DRM VC4 V3D driver
            dtoverlay=vc4-kms-v3d
            max_framebuffers=2
            
            # Don't have the firmware create an initial video= setting in cmdline.txt.
            # Use the kernel's default instead.
            disable_fw_kms_setup=1
            
            # Run as fast as firmware / board allows
            arm_boost=1
            
            [cm5]
            dtoverlay=dwc2,dr_mode=host
            
            [all]
            enable_uart=1
            dtoverlay=piscreen,drm,rotate=180,speed=18000000s
            '';
          in
          ''
            (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)

            # Add the config
            cp ${configTxt} firmware/config.txt

            # Add pi3 specific files
            cp ${pkgs.ubootRaspberryPi3_64bit}/u-boot.bin firmware/u-boot-rpi3.bin
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-2-b.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-3-b.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-3-b-plus.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-cm3.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-zero-2.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-zero-2-w.dtb firmware/

            cp -r ${pkgs.device-tree_rpi.passthru.overlays} firmware/

            # Add pi4 specific files
            cp ${pkgs.ubootRaspberryPi4_64bit}/u-boot.bin firmware/u-boot-rpi4.bin
            cp ${pkgs.raspberrypi-armstubs}/armstub8-gic.bin firmware/armstub8-gic.bin
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-4-b.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-400.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4.dtb firmware/
            cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4s.dtb firmware/
          '';
        populateRootCommands = ''
          mkdir -p ./files/boot
          ${config.boot.loader.generic-extlinux-compatible.populateCmd} -c ${config.system.build.toplevel} -d ./files/boot
        '';
      };


      services.xserver = {
        enable = true;
        windowManager.i3 = {
          enable = true;
          extraPackages = with pkgs; [
            dmenu #application launcher most people use
            i3status # gives you the default i3 status bar
            i3lock #default i3 screen locker
         ];
        };
      };

      services.openssh.enable = true;
      services.openssh.ports = [ 22 ];
      services.openssh.settings.PasswordAuthentication = false;

      users.users.root.openssh.authorizedKeys.keys = Keys.Kalipso;

      users.users.rpi = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        openssh.authorizedKeys.keys = Keys.Kalipso;
        initialPassword = "test";
      };

      boot.supportedFilesystems = pkgs.lib.mkForce [ "ext4" "vfat" ];
      boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi3;
      boot.tmp.cleanOnBoot = true;
      boot.tmp.useTmpfs = true;

      boot = {
        growPartition = true;
        kernelParams = [ "console=tty0" ];
        loader.grub.enable = false;
        loader.efi.canTouchEfiVariables = true;
      };
      
      hardware = {
        bluetooth.enable = false;
        deviceTree = {
          enable = true;
          filter = "bcm2710-rpi-3-b.dtb";
          overlays = [
            {
              name = "piscreen-overlay";
              dtboFile = "${config.boot.kernelPackages.kernel}/dtbs/overlays/piscreen.dtbo";
            }
          ];
        };
      };

      nixpkgs.hostPlatform = pkgs.lib.mkDefault "aarch64-linux";
      networking.hostName = "rpi";
      time.timeZone = "Europe/Berlin";
      system.stateVersion = "25.11";
    })
  ];
};
```
