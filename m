From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix cross-compiling by using buildPackages for build-time lndir
Date: Thu, 21 Oct 2021 03:26:18 +0000
Message-ID: <142273.c948225922@nixpkgs.nixlore.dev>
In-Reply-To: <142273@nixpkgs.nixlore.dev>
References: <142273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142273#issuecomment-948225922
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin, here's a minimal `flake.nix`:
```nix
{
inputs.nixpkgs.url = "github:NixOS/nixpkgs/4be96dbda035972f60f9e0f386aaec2abd6f1cdb";
outputs = inputs: let
  remoteNixpkgsPatches = [
    {
      meta.description = "nixos: fix cross-compiling by using buildPackages for build-time lndir";
      url = "https://github.com/NixOS/nixpkgs/pull/142273.diff";
      sha256 = "sha256-ZCDQ7SpGhH8JvAwWzdcyrc68RFEWHxxAj0M2+AvEzIg=";
    }
  ];
  originPkgs = inputs.nixpkgs.legacyPackages."x86_64-linux";
  nixpkgs = originPkgs.applyPatches {
    name = "nixpkgs-patched";
    src = inputs.nixpkgs;
    patches = map originPkgs.fetchpatch remoteNixpkgsPatches;
  };
  nixosSystem = import (nixpkgs + "/nixos/lib/eval-config.nix");
  # Uncomment to use a Nixpkgs without remoteNixpkgsPatches
  #nixosSystem = inputs.nixpkgs.lib.nixosSystem;
  in
  {
    nixosConfigurations.nixos = nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, lib, config, ... }: {
          nixpkgs.crossSystem = lib.systems.examples.armv7l-hf-multiplatform;
          services.xserver = {
            enable = true;
            desktopManager.session = [
              { name = "home-manager";
                start = ''
                  ${pkgs.runtimeShell} $HOME/.hm-xsession &
                  waitPID=$!
                '';
                bgSupport = true;
              }
            ];
          };
        })
      ];
    };
  };
}
```

Test with:
```bash
nix -L build .#nixosConfigurations.nixos.config.services.xserver.displayManager.sessionData.desktops
```
Change `nixosSystem` if you want to test without the patch.

Note that testing the `systemd-lib` commit will need you to hack through other stuffs not cross-compiling (like `mesa`) wanted by:
```bash
nix -L build .#nixosConfigurations.nixos.config.environment.etc.'"systemd/system"'.source
```
Meaning having to disable stuffs or using an overlay to set failing packages to the dummy `hello` package.
