From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 07 Feb 2023 05:22:57 +0000
Message-ID: <197885.c1420218816@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1420218816
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for the help, I got rid of the runtime error with your help. I needed to use override and not override attrs, so for anyone else I needed
> 
> ```
>           (let torchWithRocm = python3Packages.torchWithRocm;
>             in
>           openai-whisper.override {
>             torch = torchWithRocm;
>             transformers = python3Packages.transformers.override {
>               torch = torchWithRocm;
>             };
>           })
> ```
> 
> However, now when I run the program, It seems to get stuck.
> 
> I was looking at the gputargets inside hip, and indeed mine is missing (I've got gfx90c) Do you think it would be okay to add it ? https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/hip/default.nix#L166 The comment looks old, and looking at the supported GPUs, all the gfx9 should be included https://community.amd.com/t5/knowledge-base/amd-rocm-hardware-and-software-support-document/ta-p/489937 Is there anything to watch out for ? Let me know if you think I've missed something.

``gfx90c`` likely isn't supported, but go ahead and try adding it to the ``gpuTargets`` and see if it works.

> This is amazing, thanks for all the hard work @Madouura! I've been watching this issue for a long time because I never managed to use ROCm with my (unsupported?) RX 5500 XT, but I can at least start the benchmark now =]
> 
> It does fail with missing `TensileLibrary.dat` in rocBLAS, tho:
> 
> ```
> $ python benchmark.py
> CUDA support: True (Should be "True")
> CUDA version: None (Should be "None")
> HIP version: 5.4.22803-0 (Should contain "5.4")
> Current CUDA device ID: 0
> Current CUDA device name: AMD Radeon RX 5500 XT (Should be AMD, not NVIDIA)
> mul_sum(x, x):   84.2 us
> mul_sum(x, x):   10.9 us
> 
> rocBLAS error: Cannot read /nix/store/923xk8qd08k8vyyy98zn91p0dw627xcq-rocblas-5.4.2/lib/rocblas/library/TensileLibrary.dat: No such file or directory
> Aborted (core dumped)
> ```
> 
> I used this `flake.nix` to create a shell:
> 
> ```
> {
>   inputs = {
>     nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
>   };
> 
>   outputs = { self, nixpkgs }:
>     let pkgs = nixpkgs.legacyPackages."x86_64-linux";
>     in {
>       devShells.x86_64-linux.default = pkgs.mkShell {
>         buildInputs = [
>           pkgs.python3Packages.torchWithRocm
>           pkgs.rocm-smi
>           pkgs.nvtop-amd
>         ];
>       };
>     };
> }
> ```
> 
> How do I get the `.dat` files?
> 
> Thanks again!

IIRC the RX 5500 XT isn't supported on ``rocBLAS``, you're out of luck until it is.
Make an issue on the ``rocBLAS`` and see if they can help. Sorry!
