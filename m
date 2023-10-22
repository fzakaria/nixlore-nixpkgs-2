From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Sun, 22 Oct 2023 11:30:24 +0000
Message-ID: <259068.rc1367888156@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1367888156
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

I tried to fix the cudatoolkit-free build and got this:


```
CMake Error at cmake/public/cuda.cmake:65 (message):
  Found two conflicting CUDA installs:

  V11.8.89 in
  '/nix/store/cm0kgn5995f8s6wddp9pgf172cr4280h-cuda_cudart-11.8.89/include'
  and

  V11.8.89 in
  '/nix/store/r5vkgz03d42n7xivv7zfqnm3v4jvfg0v-cuda_cccl-11.8.89-dev/include;/nix/store/cm0kgn5995f8s6wddp9pgf172cr4280h-cuda_cudart-11.8.89/include;/nix/store/iyzbvj3qlq4b99l1r5507ms9hq5cl1d2-cuda_cupti-11.8.87-dev/include;/nix/store/3ygzadn7c72k5i10qffzainzgmd27dpf-cuda_nvcc-11.8.89-dev/include;/nix/store/5h2lnvvdh29mwyaind8s4rgy5fry6ik9-cuda_nvml_dev-11.8.86-dev/include;/nix/store/lqpdlm7q5a2jy5w2qkc2b2hw4048i3zk-cuda_nvrtc-11.8.89-dev/include;/nix/store/i46q6mggmvcddk9hm0d36mxrbvh4di8c-cuda_nvtx-11.8.86-dev/include;/nix/store/7jx76sywhvhy1viwh00y71r3yyamji9d-libcublas-11.11.3.6-dev/include;/nix/store/x1vbhxmkwg62yfn5kvjj16lr3r4fc6n4-libcufft-10.9.0.58-dev/include;/nix/store/1kfria0ian7hrm8cy1xhpzjaw5zcgw1r-libcurand-10.3.0.86-dev/include;/nix/store/wzqs5agmc5mj89267cl24gyab5s31c7n-libcusolver-11.4.1.48-dev/include;/nix/store/l4lq7k62wms1q9y39jv8pv2qsr4zyn99-libcusparse-11.7.5.86-dev/include;/nix/store/zpjpcd8snwr8znx56kqbllpmg990n1hf-cuda_profiler_api-11.8.86-dev/include'
Call Stack (most recent call first):
  cmake/Dependencies.cmake:44 (include)
  CMakeLists.txt:722 (include)
```
