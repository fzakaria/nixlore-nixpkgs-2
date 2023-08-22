From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: refactor to fix #220340 and #221895
Date: Tue, 22 Aug 2023 18:41:51 +0000
Message-ID: <217619.rc1302050141@nixpkgs.nixlore.dev>
In-Reply-To: <217619.rc1149875352@nixpkgs.nixlore.dev>
References: <217619@nixpkgs.nixlore.dev> <217619.rc1149875352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217619#discussion_r1302050141
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,46 +1,43 @@
> [...]
> +    which
>    ];
> 
>    buildInputs = [
> -    cuda_cudart
> -  ] ++ lib.optionals (lib.versionAtLeast cudaVersion "12.0.0") [
> -    cuda_cccl
> +    cuda_cccl #include <nv/target>

It was, in fact, required only for CUDA 12.0 and later.

The error I was running into was actually a bug due to the comparison with a version number with three components -- `versionAtLeast "12.0" "12.0.0"` evaluates to `false` so I was seeing build failures with `cudaPackages_12_0`.
