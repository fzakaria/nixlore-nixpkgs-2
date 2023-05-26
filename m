From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: update CUDA capabilities for v2.0.1 release
Date: Fri, 26 May 2023 13:28:13 +0000
Message-ID: <234085.rc1206785314@nixpkgs.nixlore.dev>
In-Reply-To: <234085.rc1206375955@nixpkgs.nixlore.dev>
References: <234085@nixpkgs.nixlore.dev> <234085.rc1206375955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234085#discussion_r1206785314
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -65,10 +65,10 @@ assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudatoolkit;
> [...]
>    setBool = v: if v then "1" else "0";
>  
> -  # https://github.com/pytorch/pytorch/blob/v1.13.1/torch/utils/cpp_extension.py#L1751
> +  # https://github.com/pytorch/pytorch/blob/v2.0.1/torch/utils/cpp_extension.py#L1744
>    supportedTorchCudaCapabilities =
>      let
> -      real = ["3.5" "3.7" "5.0" "5.2" "5.3" "6.0" "6.1" "6.2" "7.0" "7.2" "7.5" "8.0" "8.6"];
> +      real = ["3.5" "3.7" "5.0" "5.2" "5.3" "6.0" "6.1" "6.2" "7.0" "7.2" "7.5" "8.0" "8.6" "8.9" "9.0"];

AFAIK PyTorch has that there to guard against scenarios where people use extensions compiled with a version of CUDA or targeting a capability different than PyTorch.

I’m sure there are other reasons, but if it really comes down to being a runtime check to ensure extensions target the same capabilities, we (Nixpkgs) can definitely do without that check.

There is work in the future to patch it out so PyTorch respects whatever we ask it to build, but I wanted something quick to merge.
