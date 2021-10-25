From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:28:45 +0000
Message-ID: <142602.c950661143@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-950661143
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made a flake for easy diffing
```nix
{
  inputs = {
    nixpkgs.url = "/home/artturin/nixgits/my-nixpkgs";
    nixpkgsUnstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = inputs@{ self, nixpkgs, flake-utils, nixpkgsUnstable }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
    let 
      pkgs = import nixpkgs { inherit system; overlays = [ self.overlay ]; };
    in rec {
      packages = {
        diffscript = pkgs.diffscript;
        difffarm = pkgs.difffarm;
      };

    }) // {

      overlay = self: super: {
        difffarm = let
        in with self; linkFarmFromDrvs "difffarm" [
          bash
          coreutils
        ];
        crossdifffarm = let
          crosspkgs = import nixpkgs { inherit (self) system; crossSystem = nixpkgs.lib.systems.examples.aarch64-multiplatform; };
        in with crosspkgs; linkFarmFromDrvs "difffarm" [
          bash
          coreutils
        ];
        diffscript = let
        in with self; stdenvNoCC.mkDerivation rec {
          name = "diffscript";
          nativeBuildInputs = [ nixpkgsUnstable.legacyPackages.x86_64-linux.diffoscope ];
          installPhase = ''
            mkdir $out
            readlinkOrig=($(readlink ${difffarm}/*))
            readlinkCross=($(readlink ${crossdifffarm}/*))
            names=($(ls ${difffarm}))

            for ((i=0;i<=''${#readlinkOrig[@]};i++)); do
              diffoscope "''${readlinkOrig[i]}" "''${readlinkCross[i]}" > $out/''${names[i]} || true
            done

          '';
          dontUnpack = true;
          dontPatch = true;
          dontConfigure = true;
          dontBuild = true;
          dontFixup = true;
        };
      };
    };
}
```
