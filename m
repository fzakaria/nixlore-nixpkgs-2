From: "kjhoerr" <kjhoerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Tue, 15 Aug 2023 15:48:42 +0000
Message-ID: <228504.c1679173047@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1679173047
X-GitHub-Login: kjhoerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working in flakes - see my full [flake.nix here](https://github.com/kjhoerr/dotfiles/blob/5e44146ce07c5e23381514ad945f16298b6ec952/flake.nix). From how I had it laid out I just needed to add the overlays array that tracked to the pkgs spec I made for my home-manager configs, and then add that to my existing NixOS configuration outputs. Hopefully this is more adaptable to basic flake.nix usage:

```nix
{
  inputs = {
    nixos-pkgs.url = "github:NixOS/nixpkgs/nixos-23.05";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    #...
  };
  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      lib = inputs.nixos-pkgs.lib;
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      osOverlays = [
        (self: super: {
          # Override gnomeExtensions with unstable variant
          inherit (pkgs) gnomeExtensions;
        })
      ];
      #...
    in {
      nixosConfigurations.MyComputer = lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.overlays = osOverlays;
          }
        ];
      };
    };
}
```
