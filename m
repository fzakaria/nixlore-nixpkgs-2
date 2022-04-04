From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:43:38 +0000
Message-ID: <167016.c1087175630@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087175630
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I've found that this is the package set to build on linux:
> 
> ```
> nix-build --max-jobs 32 \
> -A cudaToolkitPackages_11_6.cuda_cccl \
> -A cudaToolkitPackages_11_6.cuda_cudart \
> -A cudaToolkitPackages_11_6.cuda_cuobjdump \
> -A cudaToolkitPackages_11_6.cuda_cupti \
> -A cudaToolkitPackages_11_6.cuda_cuxxfilt \
> -A cudaToolkitPackages_11_6.cuda_demo_suite \
> -A cudaToolkitPackages_11_6.cuda_documentation \
> -A cudaToolkitPackages_11_6.cuda_gdb \
> -A cudaToolkitPackages_11_6.cuda_memcheck \
> -A cudaToolkitPackages_11_6.cuda_nsight \
> -A cudaToolkitPackages_11_6.cuda_nvcc \
> -A cudaToolkitPackages_11_6.cuda_nvdisasm \
> -A cudaToolkitPackages_11_6.cuda_nvml_dev \
> -A cudaToolkitPackages_11_6.cuda_nvprof \
> -A cudaToolkitPackages_11_6.cuda_nvprune \
> -A cudaToolkitPackages_11_6.cuda_nvrtc \
> -A cudaToolkitPackages_11_6.cuda_nvtx \
> -A cudaToolkitPackages_11_6.cuda_nvvp \
> -A cudaToolkitPackages_11_6.cuda_sanitizer_api \
> -A cudaToolkitPackages_11_6.cudatoolkit \
> -A cudaToolkitPackages_11_6.cudnn \
> -A cudaToolkitPackages_11_6.cutensor \
> -A cudaToolkitPackages_11_6.fabricmanager \
> -A cudaToolkitPackages_11_6.libcublas \
> -A cudaToolkitPackages_11_6.libcufft \
> -A cudaToolkitPackages_11_6.libcufile \
> -A cudaToolkitPackages_11_6.libcurand \
> -A cudaToolkitPackages_11_6.libcusolver \
> -A cudaToolkitPackages_11_6.libcusparse \
> -A cudaToolkitPackages_11_6.libnpp \
> -A cudaToolkitPackages_11_6.libnvidia_nscq \
> -A cudaToolkitPackages_11_6.libnvjpeg \
> -A cudaToolkitPackages_11_6.magma \
> -A cudaToolkitPackages_11_6.nccl \
> -A cudaToolkitPackages_11_6.nsight_compute \
> -A cudaToolkitPackages_11_6.nsight_systems \
> -A cudaToolkitPackages_11_6.nvidia_driver \
> -A cudaToolkitPackages_11_6.nvidia_fs
> ```
> 
> Other things don't really are windows-only, or just aren't relevant to build.

We could add a `release-cuda.nix` in `pkgs/top-level` that is buildable by a Hydra.
