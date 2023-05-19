From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Fri, 19 May 2023 18:52:58 +0000
Message-ID: <232458.c1555095211@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1555095211
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found a separate issue; the `nsys-ui` binary crashes when trying to open a saved profile. I can open a separate issue for this if it makes sense.

Reproduction below:

Copy the following `flake.nix`
``` nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      inherit (pkgs) cudaPackages;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          cudaPackages.cudatoolkit
          self.packages.${system}.saxpy
        ];
      };

      packages.${system} = rec {
        default = saxpy;

        saxpy = pkgs.stdenv.mkDerivation {
          name = "saxpy";
          src = ./saxpy.cu;
          buildInputs = with cudaPackages; [ cuda_nvcc cuda_cudart ];
          dontUnpack = true;
          buildPhase = ''
            nvcc -o saxpy $src
          '';
          installPhase = ''
            mkdir -p $out/bin
            mv saxpy $out/bin/saxpy
          '';
        };
      };
    };
}
```
and `saxpy.cu` from https://gist.github.com/mcwitt/4d8e85dcb3ea7fdf49a861006c2f9df2.

1. `nix build` to compile an example CUDA program
1. `nix develop` to enter a dev shell with Nsight Systems installed (from `cudatoolkit`, since the redist `cudaPackages.nsight_systems` seems broken)
1. `nsys profile ./result/bin/saxpy` to generate a profile
1. `nsys-ui ./report1.nsys-rep` to attempt to open the profile

Fails with the following dialog (and no useful output to stderr or stdout):
![image](https://github.com/NixOS/nixpkgs/assets/319411/af10770e-eadc-4f7f-9e87-0bc131496cc8)
