From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 12:26:46 +0000
Message-ID: <249259.rc1328646811@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1326309068@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1326309068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1328646811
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
> +assert !cudaSupport || magma.cudaPackages.cudaVersion == cudaPackages.cudaVersion;

Fixed in latest.
