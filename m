From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 24 Mar 2023 08:00:50 +0000
Message-ID: <221652.rc1147230955@nixpkgs.nixlore.dev>
In-Reply-To: <221652.rc1146412064@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.rc1146412064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1147230955
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/binary-hashes.nix b/pkgs/development/python-modules/torch/binary-hashes.nix
> @@ -6,66 +6,86 @@
> [...]
> -  "1.13.1" = {
> +  "2.0.0" = {
>      x86_64-linux-38 = {
> -      name = "torch-1.13.1-cp38-cp38-linux_x86_64.whl";
> -      url = "https://download.pytorch.org/whl/cu117/torch-1.13.1%2Bcu117-cp38-cp38-linux_x86_64.whl";
> -      hash = "sha256-u/lUbw0Ni1EmPKR5Y3tCaogzX8oANPQs7GPU0y3uBa8=";
> +      name = "torch-2.0.0-cp38-cp38-linux_x86_64.whl";
> +      url = "https://download.pytorch.org/whl/cu118/torch-2.0.0%2Bcu118-cp38-cp38-linux_x86_64.whl";

@breakds  There are two versions of CUDA. One is a cudatoolkit version. Another is a driver version.
The driver supports multiple versions of cudatoolkit. 
And a new GPU like H100 needs a new cudatoolkit to support a new instruction set that is called as compute capability or ptx.

`torch-2.0.0+cu118-xxx.whl` means that the torch-2.0.0 binary is built by cudatoolkit-11.8.
It is important that the new GPU of H100 is supported by a cudatoolkit of 11.8 or higher version.
https://docs.nvidia.com/deploy/cuda-compatibility/index.html
![image](https://user-images.githubusercontent.com/2469618/227457153-38047f43-44be-4518-b310-fdbf49cf7729.png)

We can just use a latest nvidia driver supporting CUDA-12 or a driver supporting the binary.

For example, `torch-1.13.1+cu117` works with A100 and CUDA-12 driver, but `torch-1.13.1+cu117` does not work with H100 and CUDA-12 driver.
