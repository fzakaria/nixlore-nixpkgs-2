From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: python3Packages.torch: migrate to setupCudaHook
Date: Wed, 26 Jul 2023 10:39:29 +0000
Message-ID: <245516.rc1274768810@nixpkgs.nixlore.dev>
In-Reply-To: <245516.patch.4cd492b1e094@nixpkgs.nixlore.dev>
References: <245516@nixpkgs.nixlore.dev> <245516.patch.4cd492b1e094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245516#discussion_r1274768810
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -52,15 +52,9 @@
> [...]
>  
> -assert cudaSupport -> stdenv.isLinux;
> -assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");
> -
> -# confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudatoolkit;
> +with cudaPackages;

I probably shouldn't use `with`
