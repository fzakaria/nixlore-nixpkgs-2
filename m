From: "nzbr" <nzbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Mon, 16 Jan 2023 15:15:50 +0000
Message-ID: <209189.c1384200236@nixpkgs.nixlore.dev>
In-Reply-To: <209189@nixpkgs.nixlore.dev>
References: <209189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209189#issuecomment-1384200236
X-GitHub-Login: nzbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with the defaults as well as `5` `0` and `null` and all of those work on both BIOS and EFI. I've attached a recording of my test below

https://nzbr.s3.eu-central-1.wasabisys.com/2023-01-16%2016-05-23.mkv
(I might delete the file some time after the PR is merged)

The config I used for the tests:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/backport-204669-to-release-22.11";
  };

  outputs = { self, nixpkgs }: with nixpkgs.lib; {

    nixosConfigurations =
      let
        baseMod = { pkgs, modulesPath, ... }: {
          imports = [
            "${modulesPath}/installer/cd-dvd/iso-image.nix"
          ];

          isoImage.makeEfiBootable = true;

          system.stateVersion = "22.11";
        };
      in
      {
        defaults = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            baseMod
          ];
        };
        zero = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            baseMod
            {
              boot.loader.timeout = mkForce 0;
            }
          ];
        };
        five = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            baseMod
            {
              boot.loader.timeout = mkForce 5;
            }
          ];
        };
        null = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            baseMod
            {
              boot.loader.timeout = mkForce null;
            }
          ];
        };
      };

    defaultPackage.x86_64-linux = with nixpkgs.legacyPackages.x86_64-linux;
      runCommand "start-scripts" { } ''
        mkdir -p $out/{bios,efi}
        ${
          concatStringsSep "\n" (
            mapAttrsToList
              (n: x: ''
                echo '${pkgs.qemu_kvm}/bin/qemu-kvm -cdrom ${x.config.system.build.isoImage}/iso/nixos.iso -m 1024' >$out/bios/${n}.sh
                chmod +x $out/bios/${n}.sh

                echo '${pkgs.qemu_kvm}/bin/qemu-kvm -cdrom ${x.config.system.build.isoImage}/iso/nixos.iso -m 1024 -bios ${OVMF.fd}/FV/OVMF.fd' >$out/efi/${n}.sh
                chmod +x $out/efi/${n}.sh
              '')
              self.nixosConfigurations
          )
        }
      '';

  };
}
```
