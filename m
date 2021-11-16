From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Tue, 16 Nov 2021 20:17:47 +0000
Message-ID: <131416.c970644936@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#issuecomment-970644936
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to test with a flake

`nix run`
```nix
{
  inputs = {
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:Artturin/nixpkgs/x11-module-fixes";
  };

  outputs = inputs@{ self, nixpkgs }: {

    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ({ pkgs, ... }: {
          services.xserver = {
            enable = true;
            displayManager.startx.enable = true;
            displayManager.lightdm.enable = true;
            #desktopManager.gnome = {
            #  enable = true;
            #};
            desktopManager.xfce = {
              enable = true;
            };
          };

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

          environment.gnome.excludePackages = with pkgs.gnome; [
            gnome-weather
            gnome-calendar
            gnome-maps
            gnome-contacts
            gnome-software
            gnome-calculator
            gnome-calendar
            gnome-characters
            gnome-clocks
            gnome-font-viewer
            gnome-logs
            gnome-maps
            gnome-music
            pkgs.gnome-photos
            totem
            epiphany
            geary
            gnome-disk-utility
            seahorse
            sushi
            evince
            gedit
            cheese
            file-roller
            eog
            baobab
            pkgs.evolution
            gnome-backgrounds
          ];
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
