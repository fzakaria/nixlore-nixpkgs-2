From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Thu, 17 Aug 2023 02:59:28 +0000
Message-ID: <249554.rc1296620606@nixpkgs.nixlore.dev>
In-Reply-To: <249554.rc1296233497@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.rc1296233497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1296620606
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +  cudapath = symlinkJoin {
> +    name = "cuda-deps";
> +    paths = with cudaPackages; [
> +      cuda_cudart
> +      cuda_nvcc
> +      libcublas
> +    ];
> +  };

I found the problem. TIL that `make VAR=3` will completely override `VAR` in the `Makefile`, even if that `VAR` has `VAR += ...` entries in the Makefile. BUT, `VAR=3 make` will *not* completely override it and will cause the `VAR += ...` in the Makefile to append to the `3` you specified. This mistake caused `NVCCFLAGS` to be wrong in my example above. I still have not found the exact place in the Make documentation that describes this alarming "feature" with how env vars, arguments, `?=`, and `+=` interact with each other.
