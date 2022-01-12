From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Wed, 12 Jan 2022 03:56:17 +0000
Message-ID: <115218.c1010606779@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1010606779
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowanG077 this expression works for me. Would you be willing to clean it up so it can be packaged?

(borrows some code from https://github.com/mipmip/nixos/blob/45dea7930eafa18b31424be0e2d850e7a3c7504a/pkgs/open3d/default.nix)

```
        pkgs = nixpkgs.legacyPackages.${system};
        pkgsUnfree = import nixpkgs {
          inherit system;
          config = { allowUnfree = true; };
        };
        pkgsUnfreeNoCheck = import nixpkgs {
          inherit system;
          config = { allowUnfree = true; doCheck = false; };
        };
        python = pkgs.python39;
        pythonPackages = python.pkgs;

        pytorch-cuda = pkgsUnfreeNoCheck.python39Packages.pytorch.override {
          cudaSupport = true;
        };
        libtorch-cuda = pkgs.libtorch-bin.override { cudaSupport = true; };

        open3d = pythonPackages.buildPythonPackage rec {
          pname = "open3d";
          version = "0.14.1";
          format = "wheel";

          src = pythonPackages.fetchPypi {
            inherit pname version format;
            dist = "cp39";
            python = "cp39";
            abi = "cp39";
            platform = "manylinux_2_27_x86_64";
            sha256 = "sha256-rgk+O4FDXIIQbCs5zpXR5lV8x7cCekiQfaoD/83JwCA=";
          };

          patchPhase = ''
            ${pkgs.unzip}/bin/unzip ./dist/open3d-0.14.1-cp39-cp39-manylinux_2_27_x86_64.whl -d tmp
            rm ./dist/open3d-0.14.1-cp39-cp39-manylinux_2_27_x86_64.whl
            sed -i 's/sklearn/scikit-learn/g' tmp/open3d-0.14.1.dist-info/METADATA
            cd tmp
            ${pkgs.zip}/bin/zip -0 -r ../dist/open3d-0.14.1-cp39-cp39-manylinux_2_27_x86_64.whl ./*
            cd ../
          '';

          nativeBuildInputs = [
            pkgs.autoPatchelfHook
          ];

          buildInputs = with pkgs; [
            stdenv.cc.cc.lib
            libusb.out
            pytorch-cuda
            libtensorflow-bin
            pkgsUnfree.cudaPackages.cudatoolkit_11.lib
            libtorch-cuda
            libGL
          ];

          propagatedBuildInputs = with pythonPackages; [
            jupyterlab
            jupyter-packaging
            ipywidgets
            tqdm
            pyyaml
            pandas
            plyfile
            scipy
            scikitlearn
            numpy
            addict
            matplotlib
          ];
        };
```
