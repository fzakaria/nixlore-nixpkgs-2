From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA-Team: migrate from `cudatoolkit` to `cudaPackages`
Date: Wed, 17 May 2023 21:19:28 +0000
Message-ID: <232501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232501
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where possible, migrate tree-wide from use of `cudatoolkit` to `cudaPackages` (aka "cuda-redist") to reduce closure size and ease maintenance.

A quick `grep` of Nixpkgs reveals the inclusion in following packages (barring definitions). They should be changed, or a comment added describing why such a change is incorrect or impractical.

- [ ] [`arrayfire`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/arrayfire/default.nix)
- [ ] [`caffe`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/math/caffe/default.nix)
- [x] [`catboost`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/catboost/default.nix): https://github.com/NixOS/nixpkgs/pull/370663
- [ ] [`cntk`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/math/cntk/default.nix)
- [ ] [`colmap`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/misc/colmap/default.nix)
- [ ] [`cuda-library-samples`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/test/cuda/cuda-library-samples/generic.nix)
- [ ] [`cuda-samples`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/test/cuda/cuda-samples/generic.nix)
- [ ] [`cudaPackages.cudnn`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/cudnn/generic.nix)
- [ ] [`cudaPackages.cutensor`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/cutensor/generic.nix)
- [ ] [`cudaPackages.tensorrt`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/tensorrt/generic.nix)
- [ ] [`cupy`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/cupy/default.nix)
- [ ] [`elpa`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/elpa/default.nix)
- [ ] [`firestarter`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/firestarter/default.nix)
- [ ] [`forge`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/forge/default.nix)
- [ ] [`gpu-burn`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/gpu-burn/default.nix)
- [ ] [`gpu-screen-recorder`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/video/gpu-screen-recorder/default.nix)
- [x] [`gromacs`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/molecular-dynamics/gromacs/default.nix)
- [ ] [`haskellPackages`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/haskell-modules/configuration-nix.nix)
- [ ] [`hip`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/compilers/hip/default.nix)
- [ ] [`hwloc`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/hwloc/default.nix)
- [ ] [`jaxlib-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/jaxlib/bin.nix)
- [ ] [`jaxlib`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/jaxlib/default.nix)
- [ ] [`katago`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/games/katago/default.nix)
- [ ] [`libgpuarray`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/libgpuarray/default.nix)
- [ ] [`librealsense`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/librealsense/default.nix)
- [ ] [`libtorch-test`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/libtorch/test/default.nix)
- [ ] [`lightgbm`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/lightgbm/default.nix)
- [ ] [`luxcorerender`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/graphics/luxcorerender/default.nix)
- [ ] [`mxnet`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/math/mxnet/default.nix)
- [ ] [`numba`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/numba/default.nix)
- [ ] [`nvtop`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/system/nvtop/default.nix)
- [ ] [`opencv_3`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/opencv/3.x.nix)
- [ ] [`openmm`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/chemistry/openmm/default.nix)
- [ ] [`poetry2nix`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix)
- [ ] [`pycuda`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/pycuda/default.nix)
- [ ] [`pynvml`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/pynvml/default.nix)
- [ ] [`suitesparse_4_4`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/suitesparse/4.4.nix)
- [ ] [`suitesparse`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/suitesparse/default.nix)
- [ ] [`sunshine`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/servers/sunshine/default.nix)
- [ ] [`tensorflow-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/tensorflow/bin.nix)
- [ ] [`tensorflow`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/tensorflow/default.nix)
- [ ] [`terra`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/compilers/terra/default.nix)
- [ ] [`theano`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/theano/default.nix)
- [ ] [`truecrack`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/security/truecrack/default.nix)
- [x] [`ucc`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/ucc/default.nix)
- [x] [`ucx`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/ucx/default.nix)
- [ ] [`waifu2x-converter-cpp`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix)
- [ ] [`xgboost`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/xgboost/default.nix)
- [ ] [`xpra`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/X11/xpra/default.nix)
- [ ] [`zfp`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/compression/zfp/default.nix)
- [x] [`blender`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/blender/default.nix)
- [x] [`torch`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/torch/default.nix)
- [x] [`torchaudio`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/torchaudio/default.nix)
- [x] [`openmpi`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/openmpi/default.nix)
- [x] [`opensubdiv`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/opensubdiv/default.nix)
- [x] [`pcl`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/pcl/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232501
