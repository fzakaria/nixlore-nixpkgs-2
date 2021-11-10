From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:36:06 +0000
Message-ID: <144933.c965840194@nixpkgs.nixlore.dev>
In-Reply-To: <144933@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#issuecomment-965840194
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Got the following warnings when using `ananicy-cpp` and looking at `systemctl status ananicy-cpp.service` (`ananicy` seems fine):
> > ![2021-11-10_20-11-53-screenshot](https://user-images.githubusercontent.com/844343/141208525-7722e40f-1cad-4e22-929c-5a222d24c1c4.png)
> > Not sure if it is a problem, though.
> 
> idk whats going on with the cgroups as i already added `enableUnifiedCgroupHierarchy = mkDefault false;` and confirmed i have `systemd.unified_cgroup_hierarchy=0` in my `/proc/cmdline`
> 
> as recommended by upstream https://gitlab.com/ananicy-cpp/ananicy-cpp/#cgroups the relevant code is in https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/platform/linux/cgroups.cpp#L44

I was more concerned about the syntax error, but maybe it is fine.

BTW, this is what I used to test:

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.pkgsReview.url = "github:Artturin/nixpkgs/ananicyinit";
  #inputs.pkgsReview.url = "/home/artturin/nixgits/my-nixpkgs";

  outputs = inputs@{ self, nixpkgs, pkgsReview }: {

    nixosConfigurations.vm = pkgsReview.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {
          # disabledModules = [ "services/desktops/pipewire/pipewire.nix" ];
          # imports = [
          #   "${inputs.pkgsReview}/nixos/modules/services/misc/ananicy.nix"

          #   For virtualisation settings
          #   "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
          # ];
          services.ananicy = {
            enable = true;
            package = pkgs.ananicy-cpp;
          };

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
