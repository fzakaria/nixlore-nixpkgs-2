From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Sun, 26 Mar 2023 12:18:39 +0000
Message-ID: <217619.rc1148543003@nixpkgs.nixlore.dev>
In-Reply-To: <217619.rc1148503260@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev> <217619.rc1148503260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#discussion_r1148543003
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -53,25 +50,18 @@ backendStdenv.mkDerivation rec {
> [...]
> -    inherit cudaPackages;
> -  };
> -
>    meta = with lib; {
>      description = "Multi-GPU and multi-node collective communication primitives for NVIDIA GPUs";
>      homepage = "https://developer.nvidia.com/nccl";
> -    license = licenses.bsd3;
> +    # Though the NCCL has a BSD3 license, it uses CUDA which is not free.

Yeah, I think the license should be kept as BSD3, because this is what NCCL is licensed by.
