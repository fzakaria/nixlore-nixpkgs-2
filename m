From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant get pcloud appimage to work on nixos neighter from the package or the app image itself. Help!
Date: Sun, 25 Jun 2023 12:08:32 +0000
Message-ID: <239661.c1606059755@nixpkgs.nixlore.dev>
In-Reply-To: <239661@nixpkgs.nixlore.dev>
References: <239661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239661#issuecomment-1606059755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@R-VdP I assume you're reffering to this workaround: https://gist.github.com/R-VdP/999dd803c96aee0cb6a176eadef0978e right?

Do you know something I can do to fix this error :sweat_smile: 

```
[me@desktop:~]$ sudo nixos-rebuild switch --flake ~/.config/nixos#desktop
building the system configuration...
error: attribute 'currentSystem' missing

       at /nix/store/xpns0xrmibrkm4gllybl6n7lgyandvrx-source/pkgs/top-level/impure.nix:17:43:

           16|   # (build, in GNU Autotools parlance) platform.
           17|   localSystem ? { system = args.system or builtins.currentSystem; }
             |                                           ^
           18|
(use '--show-trace' to show detailed location information)
```

my flake.nix
```
{
  description = "dotfiles";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-23.05";
    home-manager.url = "github:nix-community/home-manager/release-23.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs {
        system = "x86_64-linux";
        config = { allowUnfree = true; };
      };
      lib = nixpkgs.lib;
      mkSystem = pkgs: system: hostname:
        pkgs.lib.nixosSystem {
          inherit system;
          modules = [
            { networking.hostName = hostname; }
            { system.stateVersion = "23.05"; }
            (./. + "/hosts/${hostname}/configuration.nix")
            home-manager.nixosModules.home-manager {
              home-manager = {
                  useUserPackages = false;
                  useGlobalPkgs = true;
                  users.leier = {
                    imports = [ (./. + "/hosts/${hostname}/home") ];
                    home.stateVersion = "23.05";
                  };
              };
            }
          ];
        };

    in {
      nixosConfigurations = {
        desktop = mkSystem nixpkgs "x86_64-linux" "desktop";
      };
    };
}
```

I just simply created pcloud.nix and imported it through configuration.nix
