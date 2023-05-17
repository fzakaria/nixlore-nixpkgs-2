From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA-Team: migrate to `autoAddDriverRunpath`
Date: Wed, 17 May 2023 13:07:50 +0000
Message-ID: <232420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232420
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where possible, migrate tree-wide from manual applications of `addOpenGLRunpath` to `autoAddOpenGLRunpathHook`. This will reduce package breakage and ease of maintenance.

A quick `grep` of Nixpkgs reveals the inclusion in following packages (barring definitions). They should be changed, or a comment added describing why such a change is incorrect or impractical.

- [ ] [`blender`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/blender/default.nix)
- [ ] [`cemu`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/emulators/cemu/default.nix)
- [ ] [`cntk`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/math/cntk/default.nix)
- [ ] [`cuda-library-samples`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/test/cuda/cuda-library-samples/generic.nix)
- [ ] [`cuda-samples`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/test/cuda/cuda-samples/generic.nix)
- [ ] [`cudaPackages.cuda_nvprof`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/compilers/cudatoolkit/redist/overrides.nix)
- [ ] [`cudaPackages.cudatoolkit`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/compilers/cudatoolkit/common.nix)
- [ ] [`cudaPackages.cudnn`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/cudnn/generic.nix) (update outdated comment referencing `addOpenGLRunpath`)
- [ ] [`cudaPackages.cutensor`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/cutensor/generic.nix)
- [ ] [`cudaPackages.nccl`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/nccl/default.nix)
- [ ] [`cudaPackages.nsight_systems`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/compilers/cudatoolkit/redist/overrides.nix)
- [ ] [`cupy`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/cupy/default.nix)
- [ ] [`darling`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/emulators/darling/default.nix)
- [ ] [`davinci-resolve`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/video/davinci-resolve/default.nix)
- [ ] [`faiss`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/faiss/default.nix)
- [ ] [`feishu`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/networking/instant-messengers/feishu/default.nix)
- [ ] [`ffmpeg`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/ffmpeg/generic.nix)
- [ ] [`firestarter`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/firestarter/default.nix)
- [ ] [`geekbench_4`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/misc/geekbench/4.nix)
- [ ] [`geekbench_5`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/misc/geekbench/5.nix)
- [ ] [`geekbench`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/misc/geekbench/6.nix)
- [ ] [`gpu-burn`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/misc/gpu-burn/default.nix)
- [ ] [`gst_all_1.gstreamer`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/gstreamer/bad/default.nix)
- [ ] [`hover`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/tools/hover/default.nix)
- [ ] [`hqplayerd`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/servers/hqplayerd/default.nix)
- [ ] [`jaxlib-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/jaxlib/bin.nix)
- [ ] [`jaxlib`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/jaxlib/default.nix)
- [ ] [`level-zero`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/level-zero/default.nix)
- [ ] [`libglvnd`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/libglvnd/default.nix)
- [ ] [`libgpuarray`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/libgpuarray/default.nix)
- [ ] [`libnvidia-container`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/virtualization/libnvidia-container/default.nix)
- [ ] [`libtorch-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/math/libtorch/bin.nix)
- [ ] [`mangohud`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/graphics/mangohud/default.nix)
- [ ] [`mathematica`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/science/math/mathematica/generic.nix)
- [ ] [`mpv`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/video/mpv/default.nix)
- [ ] [`numba`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/numba/default.nix)
- [ ] [`nvidia-vaapi-driver`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/nvidia-vaapi-driver/default.nix)
- [ ] [`nvtop`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/tools/system/nvtop/default.nix)
- [ ] [`obs-studio`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/video/obs-studio/default.nix)
- [ ] [`ocl-icd`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/ocl-icd/default.nix)
- [ ] [`openai-triton-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/openai-triton/bin.nix)
- [ ] [`openai-triton`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/openai-triton/default.nix)
- [ ] [`openmm`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/science/chemistry/openmm/default.nix)
- [ ] [`openvino`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/openvino/default.nix)
- [ ] [`pycuda`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/pycuda/default.nix)
- [ ] [`pynvml`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/pynvml/default.nix)
- [ ] [`renderdoc`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/tools/renderdoc/default.nix)
- [ ] [`seamly2d`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/applications/graphics/seamly2d/default.nix)
- [ ] [`tensorflow-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/tensorflow/bin.nix)
- [ ] [`tensorflow`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/tensorflow/default.nix)
- [ ] [`torch-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/torch/bin.nix)
- [ ] [`torchaudio-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/torchaudio/bin.nix)
- [ ] [`torchvision-bin`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/python-modules/torchvision/bin.nix)
- [ ] [`vulkan-loader`](https://github.com/NixOS/nixpkgs/blob/f31001c5b35d1c0a507efd3b75fafe39c37b6f67/pkgs/development/libraries/vulkan-loader/default.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232420
