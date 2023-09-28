From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 28 Sep 2023 19:09:38 +0000
Message-ID: <235226.rc1340567606@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1340567606
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cuda_cudart
> +    cuda_cccl
> +    libcublas
> +  ]);
> +
> +  env = {
> +    CUDAHOSTCXX = lib.optionalString cudaSupport "${stdenv.cc}/bin/cc";

We set this variable in `setup-cuda-hook.sh` (propagated by cuda_nvcc in natvieBuildInputs), so this should be a no-op. Also, if upstream uses `FindCUDAToolkit` and `enable_language(CUDA)`, then `CUDAHOSTCXX` is superseded by `CMAKE_CUDA_HOST_COMPILER` (which the hook should set as well)
