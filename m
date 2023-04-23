From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torch-bin: cudaPackages vs vendored cuda libraries
Date: Sun, 23 Apr 2023 08:09:29 +0000
Message-ID: <227748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227748
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a tracking issue, open so that we don't have to delay merging https://github.com/NixOS/nixpkgs/pull/221652

As https://github.com/NixOS/nixpkgs/pull/227420 rewrites `torch-bin` using `autoPatchelfHook`, we can now observe that the pre-built pytorch wheel ships vendored copies of the libraries we package in `cudaPackages`.

- This sometimes leads to having to duplicate the work between `cudaPackages` and `torch-bin`, e.g. [ensuring that libnvrtc can locate libnvrtc-builtins](https://github.com/NixOS/nixpkgs/pull/221652/files#diff-1288b59bffce3e53a3130d518d46c2c82d1d6c37314a7ce0cf3e9be9ec809c6bR70-R73), and sim. for [cudnn](https://github.com/NixOS/nixpkgs/commit/510e2ccd97f7fe392ebfc80212d4e78fcfdd06d1#diff-9b6f03714fcb7e3e19ce74b9d3f35e478670b94e5d225ac776f4135c5b11f7b9R93-R95)
- ~~https://github.com/NixOS/nixpkgs/pull/221652 both keeps the pytorch-vendored libraries and exposes some of cudaPackages to autoPatchelfHook, which makes it hard to reason about which of the two versions of a library is being used without manually inspecting the build logs~~ EDIT 2023-04-27: We currently link torch-bin against the vendored cuda libraries that come from the wheel
- We should either move the expression entirely to cudaPackages, or use only the vendored copies
- We should probably choose the former (cudaPackages)


If we migrate `torch-bin` to cudaPackages we should note that torch-bin links against versioned sonames:

```
lib/python3.10/site-packages/torch/bin/protoc
lib/python3.10/site-packages/torch/bin/nvfuser_tests
lib/python3.10/site-packages/torch/bin/protoc-3.13.0.0
lib/python3.10/site-packages/torch/lib/libcudnn.so.8
lib/python3.10/site-packages/torch/lib/libnvfuser_codegen.so
lib/python3.10/site-packages/torch/lib/libcudart-d0da41ae.so.11.0
lib/python3.10/site-packages/torch/lib/libnvToolsExt-847d78f2.so.1
lib/python3.10/site-packages/torch/lib/libtorch_cuda_linalg.so
lib/python3.10/site-packages/torch/lib/libcudnn_cnn_train.so.8
lib/python3.10/site-packages/torch/lib/libcudnn_adv_train.so.8
lib/python3.10/site-packages/torch/lib/libcudnn_ops_infer.so.8
lib/python3.10/site-packages/torch/lib/libcudnn_ops_train.so.8
lib/python3.10/site-packages/torch/lib/libnvrtc-672ee683.so.11.2
lib/python3.10/site-packages/torch/lib/libcublas.so.11
lib/python3.10/site-packages/torch/lib/libcudnn_cnn_infer.so.8
lib/python3.10/site-packages/torch/lib/libshm.so
lib/python3.10/site-packages/torch/lib/libcublasLt.so.11
lib/python3.10/site-packages/torch/lib/libcudnn_adv_infer.so.8
lib/python3.10/site-packages/torch/lib/libnvrtc-builtins.so.11.8
lib/python3.10/site-packages/torch/lib/libgomp-a34b3233.so.1

```
EDIT 2023-04-27:

- [ ] `torchvision` and `torchaudio` need to link against cudart and libnvToolsExt; currently in gets them from `${torch-bin}/${python.sitePackages}/torch/lib/`, the alternative is to use `cuda_cudart` and `cuda_nvtx`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227748
