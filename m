From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 08 Jun 2022 16:42:36 +0000
Message-ID: <108984.c1150149700@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150149700
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With everything needed for HVF and 9p landed in QEMU master branch, I've posted a nixpkgs branch with the fixes I've accumulated so far. I'll be creating separate PRs for pieces of it. So far on my M1 MacBook Pro this flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:YorikSar/nixpkgs/vm-on-darwin";
  };

  outputs = { self, nixpkgs }: {
    nixosModules = {
      vm =
        { config, pkgs, lib, modulesPath, ... }:

        {
          imports = [
            "${modulesPath}/virtualisation/qemu-vm.nix"
          ];

          system.stateVersion = "22.05";

          networking.useDHCP = false;
          networking.interfaces.eth0.useDHCP = true;

          services.getty.autologinUser = "test";
          users.users.test = {
            isNormalUser = true;
            extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
            hashedPassword = "$5$ZjxV1oXdKi61yoVw$iBoQwq3URyEeN56FZWEouw4G1UJM0eGQMLm54hmvd/8"; # "test"
          };
          security.sudo.wheelNeedsPassword = false;

          virtualisation.graphics = false;
        };
    };
    nixosConfigurations = {
      vm-x86_64 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          self.nixosModules.vm
          {
            virtualisation.qemu.pkgs = nixpkgs.legacyPackages.x86_64-darwin;
          }
        ];
      };
      vm-aarch64 = nixpkgs.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          self.nixosModules.vm
          {
            virtualisation.qemu.pkgs = nixpkgs.legacyPackages.aarch64-darwin;
          }
        ];
      };
    };
    packages.x86_64-darwin.default = self.nixosConfigurations.vm-x86_64.config.system.build.vm;
    packages.aarch64-darwin.default = self.nixosConfigurations.vm-aarch64.config.system.build.vm;
  };
}
```

On aarch64-darwin `nix run` runs VM with console output, HVF acceleration and /nix/store mounted from the host. It's crazy fast (after QEMU gets compiled, of course) and nice. I'll find an Intel Mac somewhere to test it there as well.

As a next step I want to make `nixos-rebuild build-vm` build VM start script with the current system in mind, so that you can always run it, whether you are on macOS or Linux.
