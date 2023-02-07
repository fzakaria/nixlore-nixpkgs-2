From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 07 Feb 2023 08:23:51 +0000
Message-ID: <197885.c1420375325@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1420375325
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I should mention I did exactly that setup just now and am still not getting any rocBLAS errors.
I wonder if it's your setup or there's some switch toggled if the GPU is different?
It could be that the 5500 xt's tensile stuff isn't built and it's defaulting to a non-existent tensilelibrary.dat.
In which case, the above change may not fix anything.
