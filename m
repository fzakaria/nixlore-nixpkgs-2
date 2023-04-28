From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Fri, 28 Apr 2023 14:16:54 +0000
Message-ID: <228572.c1527640742@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1527640742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with
```nix
{
  inputs.nixpkgs = {
    type = "github";
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "84966c085e2b8fe55748959f4f2fc5957f937d28";
    # it works with the commit below
    #rev = "13ea5dc163f5abde5ed5954b75179eee7c420a8e";
  };

  outputs = inputs: {
    nixosConfigurations = {
      foo = let
        system = "x86_64-linux";
        pkgs = import inputs.nixpkgs {inherit system;};
      in
        inputs.nixpkgs.lib.nixosSystem {
          system = system;
          modules = [
            {
              boot.loader.systemd-boot.enable = true;
              system.stateVersion = "23.05";
              users.users.root.password = "";

              virtualisation.vmVariantWithBootLoader = {
                boot.initrd.postDeviceCommands = ''
                  ${pkgs.parted}/bin/parted --script /dev/vda -- mklabel gpt mkpart root 0% 100%
                  ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L root /dev/disk/by-partlabel/root
                '';

                virtualisation = {
                  fileSystems."/" = {
                    device = "/dev/disk/by-label/root";
                    fsType = "ext4";
                    neededForBoot = true;
                  };

                  useDefaultFilesystems = false;
                  useEFIBoot = true;
                };
              };
            }
          ];
        };
    };
  };
}
```
