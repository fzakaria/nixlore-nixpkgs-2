From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_cccl: replace with source builds (long term goal)
Date: Wed, 11 Nov 2026 22:22:06 +0000
Message-ID: <224292.c6808477960@nixpkgs.nixlore.dev>
In-Reply-To: <224292@nixpkgs.nixlore.dev>
References: <224292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224292#issuecomment-6808477960
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is half done. #573836 built NVTX from source but CCCL is left :: https://github.com/NVIDIA/cccl 

```bash
$ nix-instantiate --eval -A cudaPackages.nvtx.src.url --arg config '{ allowUnfree = true; cudaSupport = true; }'
"https://github.com/NVIDIA/NVTX/archive/refs/tags/v3.7.0.tar.gz"

$ nix-instantiate --eval --strict -A cudaPackages.nvtx.meta.license --arg config '{ allowUnfree = true; cudaSupport = true; }' | grep -o 'shortName = "[^"]*"'
shortName = "llvm-exception"
shortName = "asl20"

$ nix-instantiate --eval -A cudaPackages.cccl.src.src.url --arg config '{ allowUnfree = true; cudaSupport = true; }'
"https://developer.download.nvidia.com/compute/cuda/redist/cccl/linux-x86_64/cccl-linux-x86_64-13.3.4.3.1-archive.tar.xz"

$ nix-instantiate --eval --strict -A cudaPackages.cccl.meta.license --arg config '{ allowUnfree = true; cudaSupport = true; }' | grep -o 'shortName = "[^"]*"'
shortName = "CUDA EULA
```
