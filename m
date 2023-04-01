From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 01 Apr 2023 03:24:03 +0000
Message-ID: <218265.rc1155049158@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1155049158
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -146,14 +145,23 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # Set the host compiler to be used by nvcc for CMake-based projects:
> -    # https://cmake.org/cmake/help/latest/module/FindCUDA.html#input-variables
> -    echo "cmakeFlags+=' -DCUDA_HOST_COMPILER=${gcc}/bin'" >> $out/nix-support/setup-hook
> +    cat <<EOF >> $out/nix-support/setup-hook
> +    cmakeFlags+=' -DCUDA_TOOLKIT_ROOT_DIR=$out'
> +    cmakeFlags+=' -DCUDA_HOST_COMPILER=${backendStdenv.cc}/bin'
> +    cmakeFlags+=' -DCMAKE_CUDA_HOST_COMPILER=${backendStdenv.cc}/bin'

NOTE: `nvidia/thrust` treats this as a path to the executable, not parent directory
TODO: check if maybe `nvidia/thrust` actually does this right
