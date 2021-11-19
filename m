From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2020-12-07 -> unstable-2021-10-18
Date: Fri, 19 Nov 2021 03:46:21 +0000
Message-ID: <145395.c973705303@nixpkgs.nixlore.dev>
In-Reply-To: <145395@nixpkgs.nixlore.dev>
References: <145395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145395#issuecomment-973705303
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> boot.initrd.kernelModules

Didn't seem to work:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.pkgsReview.url = "github:thiagokokada/nixpkgs/bump-plymouth";

  outputs = inputs@{ self, nixpkgs, pkgsReview }: {

    nixosConfigurations.vm = pkgsReview.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {
          boot.initrd.kernelModules = [ "bochs_drm" ];
          boot.plymouth.enable = true;

          users.mutableUsers = false;

          users.users.me = {
            isNormalUser = true;
            hashedPassword = "";
            extraGroups = [ "wheel" ];
          };
        })
      ];
    };
    # So that we can just run 'nix run' instead of
    # 'nix build ".#nixosConfigurations.vm.config.system.build.vm" && ./result/bin/run-nixos-vm'
    defaultPackage.x86_64-linux = self.nixosConfigurations.vm.config.system.build.vm;
    defaultApp.x86_64-linux = {
      type = "app";
      program = "${self.defaultPackage.x86_64-linux}/bin/run-nixos-vm";
    };
  };
}
```

I can see on the logs that it loaded the `bochs_drm`, however I didn't see any animation during boot.
