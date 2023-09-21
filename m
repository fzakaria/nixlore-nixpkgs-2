From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 21 Sep 2023 13:08:47 +0000
Message-ID: <249259.rc1333025086@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1333025086
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -192,12 +179,16 @@ in buildPythonPackage rec {
> [...]
>  
> +  # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
> +  # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
> +  # without extreme care to ensure they don't lock each other out of shared resources.
> +  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
>    preConfigure = lib.optionalString cudaSupport ''
>      export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
> -    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++

Do we refer to `backendStdenv.cc` somehow else now, or did we just drop it? In the latter case, I suspect things are going to break again next time nixpkgs bumps glibc
