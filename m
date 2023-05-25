From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: update CUDA capabilities for v2.0.1 release
Date: Thu, 25 May 2023 23:00:43 +0000
Message-ID: <234085.c1563610504@nixpkgs.nixlore.dev>
In-Reply-To: <234085@nixpkgs.nixlore.dev>
References: <234085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234085#issuecomment-1563610504
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build and run PyTorch with the following flake (using CUDA 11.8 for support for my 8.9-capable 4090):

```nix
{
  inputs = {
    nixpkgs.url = "github:connorbaker/nixpkgs/fix/pytorch_2_0_1-supported-cuda-targets";
    nixGL = {
      url = "github:guibou/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  nixConfig = {
    # Add the CUDA maintainer's cache to the binary cache list.
    extra-substituters = [
      "https://cuda-maintainers.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
    ];
  };

  outputs = {
    self,
    nixpkgs,
    nixGL,
  }: let
    system = "x86_64-linux";
    nvidiaDriver = {
      version = "530.41.03";
      sha256 = "sha256-riehapaMhVA/XRYd2jQ8FgJhKwJfSu4V+S4uoKy3hLE=";
    };

    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        enableUnfree = true;
        cudaSupport = true;
        cudaCapabilities = ["8.9"];
        cudaForwardCompat = false;
      };
      overlays = [
        (final: prev: {
          python3 = prev.python310;
          python3Packages = prev.python310Packages;
          cudaPackages = prev.cudaPackages_11_8;
        })
        nixGL.overlays.default
      ];
    };

    inherit (pkgs) python3 python3Packages nixgl;
    inherit (nixgl.nvidiaPackages nvidiaDriver) nixGLNvidia;
  in {
    devShells.${system}.default = pkgs.mkShell {
      packages = [
        python3
        python3Packages.torch
        nixGLNvidia
      ];

      # Make an alias for python so it's wrapped with nixGLNvidia.
      shellHook = ''
        alias python3="${nixGLNvidia.name} python3"
        alias python="${nixGLNvidia.name} python3"
      '';
    };

    formatter.${system} = pkgs.alejandra;
  };
}
```
