From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 20:17:53 +0000
Message-ID: <139213.c926123644@nixpkgs.nixlore.dev>
In-Reply-To: <139213@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#issuecomment-926123644
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to test: 
put this in `flake.nix` and run `nix run --no-write-lock-file` 
```nix
{
  inputs = {
    nixpkgs.url = "github:Artturin/nixpkgs/plasmashellid";
    nixpkgs1.url = "github:Artturin/nixpkgs/plasmawayland";
  };

  outputs = inputs@{ self, nixpkgs, nixpkgs1 }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {
          disabledModules = [ "services/x11/desktop-managers/plasma5.nix" ];
          imports = [
            "${inputs.nixpkgs1}/nixos/modules/services/x11/desktop-managers/plasma5.nix"

            ## For virtualisation settings
            "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
          ];
          environment.systemPackages = with pkgs; [
            libnotify
          ];

          services.xserver = {
            enable = true;
            displayManager.sddm = {
              enable = true;
              settings.Wayland.SessionDir = 
                "${pkgs.plasma5Packages.plasma-workspace}/share/wayland-sessions";
            };
            desktopManager.plasma5 = {
              enable = true;
              runUsingSystemd = true;
            };
          };

          # Documentation for these is in nixos/modules/virtualisation/qemu-vm.nix
          virtualisation = {
            memorySize = 1024 * 3;
            diskSize = 1024 * 4;
            cores = 4;
            msize = 104857600;
          };

          boot.tmpOnTmpfs = true;
          documentation.enable = false;
          users.mutableUsers = false;
          users.defaultUserShell = pkgs.zsh;
          users.users.root = {
            password = "root";
          };
          users.users.user = {
            password = "user";
            isNormalUser = true;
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

then in a terminal in the vm run `notify-send test`
