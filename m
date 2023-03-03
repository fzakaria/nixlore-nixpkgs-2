From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 09:40:05 +0000
Message-ID: <218265.rc1124226360@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123980149@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123980149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1124226360
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -151,9 +150,31 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://cmake.org/cmake/help/latest/envvar/CUDAHOSTCXX.html
> +    # https://cmake.org/cmake/help/latest/variable/CMAKE_CUDA_HOST_COMPILER.html
> +
> +    # For non-CMake projects:
> +    # FIXME: results in "incompatible redefinition" warnings ...but we keep
> +    # both this and cmake variables until we come up with a more general
> +    # solution
> +    # https://docs.nvidia.com/cuda/cuda-compiler-driver-nvcc/index.html#compiler-bindir-directory-ccbin

Yeah, I've been preventing myself from moving all of the other comments out of strings. It's going to take a lot of will to keep that for a separate PR xD
