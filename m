From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: don't start Plymouth on config switch
Date: Sat, 31 Dec 2022 23:15:16 +0000
Message-ID: <199784.c1368292447@nixpkgs.nixlore.dev>
In-Reply-To: <199784@nixpkgs.nixlore.dev>
References: <199784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199784#issuecomment-1368292447
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've not experienced this issue on NixOS versions 21.11, 22.05, and 22.11. All are using Plymouth, GDM, and GNOME. Can you reproduce this in a virtual machine easily with an example configuration?

@necrophcodr Yes, I've reproduced it in a VM. It appears that `boot.initrd.systemd.enable = true` is necessary for the issue to arise. Here's the test flake:

```nix
{
  description = "Plymouth bug reproducer";

  inputs = {
    nixpkgs = {
      url = github:NixOS/nixpkgs/nixos-22.11;
    };
  };

  outputs = { nixpkgs, ... }: {
    nixosConfigurations = {
      plymouth-vm-test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          {
            #############################################################################
            # Comment this line and switch to the new configuration to trigger the bug: #
            #############################################################################
            systemd.services.plymouth-start.description = "testing";

            # Enable Plymouth.
            boot.plymouth.enable = true;
            boot.initrd.systemd.enable = true;

            # Enable GDM+GNOME.
            services.xserver = {
              enable = true;
              displayManager.gdm.enable = true;
              desktopManager.gnome.enable = true;
            };

            # Test user.
            users.users.nixosvmtest = {
              isNormalUser = true;
              initialPassword = "test";
              group = "nixosvmtest";
              extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
            };
            users.groups.nixosvmtest = {};

            # Enable flakes.
            nix.settings.experimental-features = [ "nix-command" "flakes" ];

            # State version.
            system.stateVersion = "22.11";
          }
        ];
      };
    };
  };
}
```
