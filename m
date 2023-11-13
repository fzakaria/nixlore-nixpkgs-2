From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-glib add `getconf` into `nativeBuildInputs`
Date: Mon, 13 Nov 2023 19:44:41 +0000
Message-ID: <236470.c1808920728@nixpkgs.nixlore.dev>
In-Reply-To: <236470@nixpkgs.nixlore.dev>
References: <236470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236470#issuecomment-1808920728
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.armv7l-hf-multiplatform.dbus-glib` builds fine on master, however getconf is used in the build if the system isn't detected

`    lt_cv_sys_max_cmd_len=`(getconf ARG_MAX) 2> /dev/null``

The value of this would likely be wrong when cross-compiling.

Your cross flake is wrong which could be the cause of the failure.

This is correct

```nix
{
  description = "Testing some armv7l cross compilation";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        inherit (inputs.nixpkgs) lib;
        overlays = [
          (final: prev: {
            dbus-glib = prev.dbus-glib.overrideAttrs (finalAttrs: prevAttrs: {
              nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [
                prev.getconf
              ];
            });
          })
        ];
      in {
        # Cross compile NixOS.
        nixosConfigurations.method1 = lib.nixosSystem {
          inherit system;
          modules = [
            {
              nixpkgs.overlays = overlays;
              nixpkgs = {
                crossSystem = lib.systems.examples.armv7l-hf-multiplatform;
              };
            }
          ];
        };

        packages.default = self.nixosConfigurations.${system}.method1.config.system.build.vm;
      });
}
```
