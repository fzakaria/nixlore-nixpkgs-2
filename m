From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Tue, 06 Jun 2023 10:05:33 +0000
Message-ID: <115218.c1578342266@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1578342266
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging @pfmephisto, you are probably interested :).

Yes. I have something working. I have found no way to get pytorch to output the split cuda libraries. I tried various things but building it takes ages so I stopped trying since I didn't really need t anyway. See the `pytorchSplitCuda` which is unused.

```nix
{ stdenv, lib, buildPythonPackage, fetchPypi, addict
, numpy, matplotlib, ipywidgets, pandas, pyyaml, tqdm
, autoPatchelfHook, llvm_10, xorg, libtorch-bin, libtensorflow, libusb
, cudaPackages, libGL, nbformat, dash, configargparse, pyquaternion, scikit-learn
, expat, pytorchWithCuda }:

let
  nbformat-570 = nbformat.overridePythonAttrs (old: rec {
    version = "5.7.0";

    JUPYTER_PLATFORM_DIRS=1;
    src = fetchPypi {
      inherit version;
      pname = old.pname;
      hash = "sha256-HUdgwVwaBCae9crzdb6LmN0vaW5eueYD7Cvwkfmw0/M=";
    };
  });

  pytorchSplitCuda = pytorchWithCuda.overridePythonAttrs (old: rec {
    preConfigure = old.preConfigure + ''
      export BUILD_SPLIT_CUDA=1
    '';
  });
in buildPythonPackage rec {
    pname = "open3d";
    version = "0.17.0";
    format = "wheel";

    src = fetchPypi {
      inherit pname version format;
      sha256 = "sha256-PcMAaXMgu2iCRsXQn2gQRYFcMyIlaFc/GWSy11ZDFlc=";
      dist = "cp310";
      python = "cp310";
      abi = "cp310";
      platform = "manylinux_2_27_x86_64";
    };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  autoPatchelfIgnoreMissingDeps = [
    "libtorch_cuda_cpp.so"
    "libtorch_cuda_cu.so"
  ];

  # Fix llvm library name to match Ubuntu name
  # Remove libraries that actually should be provided by environment
  postInstall = ''
    ln -s "${llvm_10.lib}/lib/libLLVM-10.so" "$out/lib/libLLVM-10.so.1"

    rm $out/lib/python3.10/site-packages/open3d/libGL.so.1
    rm $out/lib/python3.10/site-packages/open3d/swrast_dri.so
    rm $out/lib/python3.10/site-packages/open3d/libgallium_dri.so
    rm $out/lib/python3.10/site-packages/open3d/kms_swrast_dri.so
    rm $out/lib/python3.10/site-packages/open3d/libEGL.so.1
  '';

  buildInputs = [
    stdenv.cc.cc.lib
    libusb.out
    libGL
    cudaPackages.cudatoolkit
    libtorch-bin
    libtensorflow
    expat
    xorg.libXfixes
    nbformat
  ];

  propagatedBuildInputs = [
    # py deps
    numpy
    dash
    configargparse
    scikit-learn
    ipywidgets
    addict
    matplotlib
    pandas
    pyyaml
    tqdm
    pyquaternion
    pytorchWithCuda
  ];
}
```
