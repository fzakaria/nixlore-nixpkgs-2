From: "hydrz" <hydrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Fri, 16 May 2025 09:21:45 +0000
Message-ID: <254265.c2886154606@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-2886154606
X-GitHub-Login: hydrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution:
Use pkgs.symlinkJoin to create a custom Flutter package that excludes its LICENSE file.

```
# flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { self, nixpkgs }: 
  let 
    flutter= pkgs.symlinkJoin {
      name = "custom-flutter";
      paths = [ nixpkgs.flutter ];
      postBuild = ''
        rm -f $out/LICENSE
      '';
    };
  {
    nixosConfigurations.config = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        {
          # needed to satisfy assertions
          imports = [ /etc/nixos/hardware-configuration.nix ];
          boot.loader.grub.devices = [ "/again/just/so/it/doesnt/error/out" ];
          environment.systemPackages =
            with nixpkgs.legacyPackages."x86_64-linux"; [ xmlformat flutter ];
        }
      ];
    };
  };
}
```
