From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaFlags: Incorrect cudaGencode when cudaForwardCompat is true
Date: Thu, 09 Feb 2023 04:06:33 +0000
Message-ID: <215436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215436
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `cudaForwardCompat = true`, invalid architectures are present in `cudaGencode`.

Loading master in the REPL and taking a look:

```nix
nix-repl> legacyPackages.x86_64-linux.cudaPackages_11_8.cudaFlags.cudaGencode
[ "-gencode=arch=compute_35,code=sm_35" "-gencode=arch=compute_50,code=sm_50" "-gencode=arch=compute_52,code=sm_52" "-gencode=arch=compute_60,code=sm_60" "-gencode=arch=compute_61,code=sm_61" "-gencode=arch=compute_70,code=sm_70" "-gencode=arch=compute_75,code=sm_75" "-gencode=arch=compute_80,code=sm_80" "-gencode=arch=compute_86,code=sm_86" "-gencode=arch=compute_compute_86,code=compute_compute_86" ]
```

The last entry is not a valid architecture, per https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/#gpu-name-gpuname-arch.

I believe the cause is this line:

https://github.com/NixOS/nixpkgs/blob/7483351ce74b8d9765c17b76b5c7754bf4573d99/pkgs/development/compilers/cudatoolkit/flags.nix#L68

`cudaPTXArchs` will already have a `compute_` prefix. Instead, I think you should use `cudaRealCapabilities` to construct the value, the the same way you do at the beginning of `cudaGencode` for the `sm` prefix (you don't use `cudaRealArchs`, the counterpart to `cudaPTXArchs`).

Maybe like the following?

```nix
cudaGencode = gencodeMapper "sm" cudaRealCapabilities ++ lib.optionals (config.cudaForwardCompat or true) (gencodeMapper "compute" [ (lib.last cudaRealCapabilities) ]);
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215436
