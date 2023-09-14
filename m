From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 14 Sep 2023 22:01:30 +0000
Message-ID: <249259.rc1326558969@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1326558969
X-GitHub-Login: samuela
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

```suggestion
assert (MPISupport && cudaSupport) -> mpi.cudatoolkit == cudaPackages.cudatoolkit;
assert cudaSupport -> magma.cudaPackages.cudaVersion == cudaPackages.cudaVersion;
```
not blocking, but while we're here
