From: "pfmephisto" <pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Tue, 02 May 2023 08:50:35 +0000
Message-ID: <115218.c1531104219@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1531104219
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to get Open3D to work with python3.10 and I have gotten this far.

I seem to have trouble with the libraries that I mention under `autoPatchelfIgnoreMissingDeps`
If I include `mesa` as a dependency most of them are found but  at run time I get an error that it can not find the `swrast` driver, which seems to me that it is not using the GPU but trying to rely on a fallback solution.
If I leave `mesa` out my issue now becomes that `libglapi` can not be found. So I have the impression that actually something with `libGL` is off, but I'm not sure what.

Which ever way I keep tying things something always does not seem to work properly.

Did anyone manage to get it to work or has any suggestions.
```
{ config, pkgs, lib, fetchPypi, fetchurl, ... }:
let
  unstable = import <nixos-unstable> {
    config.allowUnfree = true;
    config.cudaSupport = true;
  };


  my_python = unstable.pkgs.python3.override {
    packageOverrides = self: super: {

      nbformat = super.buildPythonPackage rec {

        pname = "nbformat";
        version = "5.7.0";
        format = "wheel";
        src = pkgs.fetchurl {
          url = "https://files.pythonhosted.org/packages/5c/9f/957655d02f43b8bff77e6da08c94472b1229c13e7455bbd662163c9b78c0/nbformat-5.7.0-py3-none-any.whl";
          sha256 = "sha256-GwXsLFUsLxrcdF9O3c4erIyp/9Wbuf2FnoJ+qgMTGfk=";
        };

        buildInputs = with super; [
          fastjsonschema
          jupyter_core
          jsonschema
        ];

        propagatedBuildInputs = with super; [
          fastjsonschema
          jsonschema
        ];

      };
    };
  };


  ml_python_packages = ps: with ps; [
    pip
    ipykernel
    torch-bin
    tensorflowWithoutCuda
    gpustat
    plotly
    scipy
    numpy
    dash
    werkzeug
    nbformat
    configargparse
    ipywidgets
    addict
    pillow
    matplotlib
    pandas
    pyyaml
    scikit-learn
    tqdm
    pyquaternion
    (
      buildPythonPackage rec {
        pname = "open3d";
        version = "0.17.0";
        format = "wheel";

        src = unstable.python3Packages.fetchPypi {
          inherit pname version format;
          sha256 = "sha256-PcMAaXMgu2iCRsXQn2gQRYFcMyIlaFc/GWSy11ZDFlc=";
          dist = "cp310";
          python = "cp310";
          abi = "cp310";
          platform = "manylinux_2_27_x86_64";
        };


        nativeBuildInputs = [
          unstable.autoPatchelfHook
        ];

        autoPatchelfIgnoreMissingDeps = [
          "libLLVM-10.so.1"
          #"libglapi.so.0"
          #"libdrm.so.2"
          #"libexpat.so.1"
          #"libXfixes.so.3"
          #"libXxf86vm.so.1"
        ];

        buildInputs = with unstable; [
          mesa
          zstd
          stdenv.cc.cc.lib
          libusb.out
          glibc
          libGL
          cudaPackages.cudatoolkit
          pkgs.libtorch-bin
          libtensorflow

        ];

        propagatedBuildInputs =  with unstable; [
          (my_python.withPackages(
            ps: with ps; [
              numpy
              dash
              werkzeug
              nbformat
              configargparse
              ipywidgets
              addict
              pillow
              matplotlib
              pandas
              pyyaml
              scikit-learn
              tqdm
              pyquaternion
              #pywinpty
          ]))
        ];


      })

    ];

in
  {

    nixpkgs.config = {
      allowUnfree = true;
      cudaSupport = true;
    };


    # List packages installed in system profile. To search, run:
    environment.systemPackages = with unstable.pkgs; [
      cudaPackages.cudatoolkit
          cudaPackages.cudnn
          conda
          wget
          nvtop
          ctop
          (my_python.withPackages ml_python_packages)
    ];


}


```
