From: "cgeorgii" <cgeorgii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"haskellPackages.mkDerivation:?= =?utf-8?q?_propagate_pc_deps_for=E2=80=A6?=
Date: Sun, 05 Nov 2023 15:03:19 +0000
Message-ID: <260907.c1793762060@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907#issuecomment-1793762060
X-GitHub-Login: cgeorgii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a [similar problem](https://discourse.nixos.org/t/error-missing-dependencies-on-foreign-libraries-when-building-sdl2-ttf-package/35009) when trying to install `sdl2-ttf` and managed to find a workaround when reading the snippet above. Here's the relevant part of the fix:


```nix
  outputs = { self, nixpkgs, flake-utils, pre-commit-hooks }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        packageName = "game-sdl";
        pkgs = nixpkgs.legacyPackages.${system};
        haskellPackages = pkgs.haskellPackages.override {
          overrides = self: super: rec {
            sdl2-ttf = with pkgs.haskell.lib;
              pkgs.lib.pipe super.sdl2-ttf
                [
                  unmarkBroken
                  dontCheck
                  (p: overrideCabal p (old: old // { __onlyPropagateKnownPkgConfigModules = true; }))
                  (p: addSetupDepends p [ pkgs.pkg-config pkgs.SDL2 pkgs.SDL2_ttf ])
                ];
          };
        };
      in

```

The _really_ important lines are these two:

```nix
(p: overrideCabal p (old: old // { __onlyPropagateKnownPkgConfigModules = true; }))
(p: addSetupDepends p [ pkgs.pkg-config pkgs.SDL2 pkgs.SDL2_ttf ])
```

#### Notes
- `overrideCabal` and `addSetupDepends` come from `pkgs.haskell.lib`.
