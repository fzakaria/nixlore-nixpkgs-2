From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 20:11:33 +0000
Message-ID: <106888.c745538812@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-745538812
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having said that, I don't know how optix is related to CUDA.

I'm confused about it as well, so I looked into it a bit. Here's what I've learned so far (may be wrong!):
- Enabling CUDA support (`WITH_CYCLES_DEVICE_CUDA`) requires the CUDA headers to be available, _unless_ [`WITH_CUDA_DYNLOAD`](https://developer.blender.org/diffusion/B/browse/master/intern/cycles/device/cuda/device_cuda.h$26) is enabled.
- Enabling OptiX support (`WITH_CYCLES_DEVICE_OPTIX`) requires the OptiX headers to be available, but does _not_ require the CUDA headers to be available if [`WITH_CUDA_DYNLOAD`](https://developer.blender.org/diffusion/B/browse/master/intern/cycles/device/device_optix.cpp$37) is enabled.
- If `WITH_CYCLES_CUDA_BINARIES` is enabled and `cudatoolkit` is available then the CUDA kernels will be compiled at build time, including the OptiX kernels if OptiX is enabled and `OPTIX_ROOT_DIR` is set.
- If `WITH_CYCLES_CUDA_BINARIES` is not enabled or `cudatoolkit` is not available then both the CUDA/OptiX headers can be built on demand if `cudatoolkit` and the OptiX SDK are available. The [OptiX](https://developer.blender.org/rBaeb42cf8ab2f9c8a7066748ff4889bc8a387dc0d) support is relatively new and I'm not sure how it works.
- OptiX itself seems to be part of the NVIDIA driver.

So, it seems like it's pretty complicated. It doesn't seem like it's possible to enable OptiX support without the OptiX headers, but it does seem possible to build OptiX/CUDA support without the CUDA headers.

Also, while it's not strictly related to this PR, it seems like it's possible to build Blender with dynamic support with CUDA. I might make a separate PR for enabling that, since it would mean that Blender would not need to be rebuilt when someone enables `config.cudaSupport`.
