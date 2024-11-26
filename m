From: "gk5885" <gk5885@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 26 Nov 2024 20:19:05 +0000
Message-ID: <260754.c2501839916@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2501839916
X-GitHub-Login: gk5885
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been following this bug for a bit and finally found some time to try to get it installed for myself.  My OS knowledge is pretty superficial and I'm relatively new to NixOS so I went with what looked to be the most turnkey version with [nix-community/raspberry-pi-nix](https://github.com/nix-community/raspberry-pi-nix).

The trick to getting the whole thing bootstrapped for me was to start with the rpi5 running Rasperry PI OS and Nix.  I used that to build the SD image and avoid any of the cross-compilation issues.  Then I wrote the image to a new SD card and used it to boot NixOS.

Here are the steps that feel like they're pretty repeatable:

1. Copy the `flake.nix` that @tobiasBora [posted](https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2322817130), but with a few modifications:
   *   I couldn't build sdImage without also including `raspberry-pi-nix.nixosModules.sd-image` in the modules. 
   *   I also got rid of cachix, but not because it didn't work.  I just didn't want to deal with it.
   *   I changed nixpkgs and `system.stateVersion` to 24.05 because that's what I have for everything else.

This is my flake with the modifications:
  
  ```
  {
  description = "Bramble Test 5";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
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
        time.timeZone = "America/Chicago";
        users.users.root = {
          initialPassword = "root";
        };
        # Define a user account. Don't forget to set a password with ‘passwd’.
        users.users.gak = {
          isNormalUser = true;
          extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
          initialPassword = "gak";
        };

        networking = {
          hostName = "bramble-test-5";
        };
        environment.systemPackages = with pkgs; [
          emacs
          git
          wget
        ];
        services.openssh = {
          enable = true;
        };
        system.stateVersion = "24.05";
      };

    in
      {
        nixosConfigurations = {
          bramble-test-5 = nixosSystem {
            system = "aarch64-linux";
            modules = [ raspberry-pi-nix.nixosModules.raspberry-pi raspberry-pi-nix.nixosModules.sd-image  basic-config ];
          };
        };
      };
}
  ```
2.  Run `nix  --experimental-features 'nix-command flakes' build '.#nixosConfigurations.bramble-test-5.config.system.build.sdImage'` to build the image and wait a few hours.  
3. Write the image to an SD card.  I have an SD card reader on my PC (`/dev/sde`), so I scp'd it over and  used `nix-shell -p zstd` to run `zstdcat nixos-sd-image-24.05.20241116.e8c38b7-aarch64-linux.img.zst | dd of=/dev/sde status=progress`.
4. Pop the new SD card in and reboot.
![image](https://github.com/user-attachments/assets/dd2b58ca-1314-41dd-a4ad-3603cca5be74)

I haven't done much to test it out beyond that, but I was pretty happy getting it that state.  Next on the TODO list is to figure out if I can get it booting off of the NVMe instead of the SD card.
