From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 15:54:08 +0000
Message-ID: <221652.rc1146412064@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.8ca0febb00d1@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.8ca0febb00d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1146412064
X-GitHub-Login: breakds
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

Had another question. It seems to me that the binaries here would only work when `torch` is used with `CUDA` 11.8, is that right?

I tried to build it with cuda 11.7 and it can build and run

```
>>> import torch
>>> torch.version.cuda
'11.7'
```

Can this be a potential problem, if the original torch binary is built from CUDA 11.8?

Thanks!
