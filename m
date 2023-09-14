From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 14 Sep 2023 14:19:45 +0000
Message-ID: <249259.rc1326029070@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1325139899@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1325139899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1326029070
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -52,15 +52,15 @@
> [...]
>  assert cudaSupport -> stdenv.isLinux;
>  assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");
>  
>  # confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudatoolkit;
> +assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudaPackages.cudatoolkit;
> +assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudaPackages.cudatoolkit;

Fixed in https://github.com/NixOS/nixpkgs/commit/ea939b9d1db4dc72bd24f3459e856ec02238f8ff
