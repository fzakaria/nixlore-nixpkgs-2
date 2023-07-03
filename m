From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Mon, 03 Jul 2023 13:54:05 +0000
Message-ID: <240457.c1618332381@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1618332381
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dessix can you reproduce these? I'm most concerned with the ones under Failures.

With `~/.config/nixpkgs/config.nix`:
```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
}
```
Running:
```bash
nix build --impure --keep-going -L .#legacyPackages.x86_64-linux.cudaPackages_12_2.{autoAddOpenGLRunpathHook,backendStdenv,cuda_cccl,cuda_cudart,cuda_cuobjdump,cuda_cupti,cuda_cuxxfilt,cuda_demo_suite,cuda_documentation,cuda_gdb,cuda_nsight,cuda_nvcc,cuda_nvdisasm,cuda_nvml_dev,cuda_nvprof,cuda_nvprune,cuda_nvrtc,cuda_nvtx,cuda_nvvp,cuda_opencl,cuda_profiler_api,cuda_sanitizer_api,cudatoolkit,cutensor,fabricmanager,libcublas,libcufft,libcufile,libcurand,libcusolver,libcusparse,libnpp,libnvidia_nscq,libnvjitlink,libnvjpeg,nccl,nsight_compute,nsight_systems,nvidia_fs}
```
I see the following (all but those under Failures are expected):

- Unavailable for `x86_64-linux`:
  - `cuda_compat`
  - `libcudla`
  - `nsight_vse`
  - `visual_studio_integration`
- Marked as broken
  - `nvidia_driver`
- Not updated for 12.2
  - `cuda-library-samples`
  - `cuda-samples`
  - `tensorrt`
- Failures
  - `cuda_gdb`: <https://gist.github.com/ConnorBaker/9e52185252165424841bc8078dab2e0b>
    - Missing `libgmp` dependency?
  - `libcusolver`: <https://gist.github.com/ConnorBaker/229c5c17ed3a8189106deb0c67e63e7b>
    - Missing `libnvJitLink` and `libcusparse` dependency?
  - `libcusparse`: <https://gist.github.com/ConnorBaker/1065033fe0d45f9f30f11a25501f4520>
    - Missing `libnvJitLink` dependency?
  - `nsight_compute`: <https://gist.github.com/ConnorBaker/634cf3c033b2eab8b9dc2a265e2a3484>
    - Looks like lots of missing dependencies?
  - `nccl`: <https://gist.github.com/ConnorBaker/6cb69a17a8f125be882c3a4470f93c3c>
    - Is NCCL not respecting the version of `cudaPackages` it should be built with? Notice in the log the reference to `cuda_nvcc-11.8.89`.
      - If that's the case, ignore this; it's a bug in how we package NCCL.
