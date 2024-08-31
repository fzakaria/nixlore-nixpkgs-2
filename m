From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sat, 31 Aug 2024 07:42:47 +0000
Message-ID: <260754.c2322817130@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2322817130
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leo60228 Yeah, the steps in https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_5#Alternative_board-specific_installation_notes are not the ones that I was having issues with… but why do you say that they should be updated with `nixos-hardware`? Can't we simply use the kernel rpi5 that is now in nixpkgs? Or is this kernel different from the official rpi5 kernel?

Regarding the Setting up a generic UEFI NixOS, the main difference to me with your section is that it does not mention that one must enable DT… hence it seems like this uses ACPI mode, in which case how can this even have a chance to work with the rpi5 kernel that expects DT? Or do you mean that the upstream EDK2 readme mentions somewhere `If you're running the RPi downstream kernel, enabling Device Tree instead of ACPI will provide better hardware support. `, and the wiki expects the user to follow this recommendation?

But yeah, the wiki page is getting a bit messy now ^^

> I had the least issues with what is now https://github.com/nix-community/raspberry-pi-nix so you might start with that until a solution to the device tree problem is found.

Yeah, this worked flawlessly, with cache provided by cachix. For reference I added in my `configuration.nix`
```
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
  nix = {
    settings = {
      # Enable flakes and new 'nix' command
      experimental-features = "nix-command flakes";
      # Add binary cache
      trusted-substituters = [ "https://nix-community.cachix.org" ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
  };
```
to enable flake and cachix and emulate compilation on aarch64, then I created a `flake.nix` containing:
```
{
  description = "raspberry-pi-nix example";
  nixConfig = {
    # Only during the first build, otherwise I don't want to allow such a binary cache
    extra-substituters = [ "https://nix-community.cachix.org" ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    raspberry-pi-nix.url = "github:nix-community/raspberry-pi-nix";
  };

  outputs = { self, nixpkgs, raspberry-pi-nix }:
    let
      inherit (nixpkgs.lib) nixosSystem;
      basic-config = { pkgs, lib, ... }: {
        # bcm2711 for rpi 3, 3+, 4, zero 2 w
        # bcm2712 for rpi 5
        # See the docs at:
        # https://www.raspberrypi.com/documentation/computers/linux_kernel.html#native-build-configuration
        raspberry-pi-nix.board = "bcm2712";
        time.timeZone = "Europe/Paris";
        users.users.root = {
          initialPassword = "some password to change";
          openssh.authorizedKeys.keys = [
            "some ssh key"
          ];          
        };
          # Define a user account. Don't forget to set a password with ‘passwd’.
        users.users.me = {
          isNormalUser = true;
          extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
          initialPassword = "my initial password to change";
          openssh.authorizedKeys.keys = [
            "my ssh key to login directly via ssh"
          ];
        };

        networking = {
          hostName = "myrpi5";
          #useDHCP = false;
          #interfaces = { wlan0.useDHCP = true; };
        };
        environment.systemPackages = with pkgs; [
          emacs
          git
          wget
          bluez
          bluez-tools
        ];
        services.openssh = {
          enable = true;
        };
        hardware = {
          bluetooth.enable = true;
         # TODO: check if needed
          # raspberry-pi = {
          #   config = {
          #     all = {
          #       base-dt-params = {
          #         # enable autoprobing of bluetooth driver
          #         # https://github.com/raspberrypi/linux/blob/c8c99191e1419062ac8b668956d19e788865912a/arch/arm/boot/dts/overlays/README#L222-L224
          #         krnbt = {
          #           enable = true;
          #           value = "on";
          #         };
          #       };
          #     };
          #   };
          # };
        };
        system.stateVersion = "23.11";
      };

    in
      {
        nixosConfigurations = {
          myrpi5 = nixosSystem {
            system = "aarch64-linux";
            modules = [ raspberry-pi-nix.nixosModules.raspberry-pi basic-config ];
          };
        };
      };
}
```
basically copy/pasted from the readme with a few additions to add ssh keys (I have no HDMI monitor hence I want to be able to connect directly) and build it with:
```
$ nix build '.#nixosConfigurations.myrpi5.config.system.build.sdImage'
```
Then just burn on the SD card:
```
$ sudo su
# zstdcat -v result/sd-image/nixos-sd-image-23.11.20240709.205fd42-aarch64-linux.img.zst > /dev/mmcblk0
```
and finally just boot the raspberry pi, I did it with ethernet plugged (no monitor), and after a bit of nmap or check the internet box to get the raspberry pi IP, I could just connect via ssh directly. Great, now I need to check hardware support!
