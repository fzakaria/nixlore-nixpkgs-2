From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Wed, 16 Aug 2023 17:37:57 +0000
Message-ID: <249554.rc1296236787@nixpkgs.nixlore.dev>
In-Reply-To: <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1296236787
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5484,9 +5484,8 @@ with pkgs;
>    };
>  
>    gpu-burn = callPackage ../applications/misc/gpu-burn {
> -    # gpu-burn doesn't build on gcc11. CUDA 11.3 is the last version to use
> -    # pre-gcc11, in particular gcc9.
> -    stdenv = gcc9Stdenv;
> +    cudaPackages = cudaPackages_11_8; # requires cuda 11.8
> +    stdenv = gcc11Stdenv; # cuda 11.8 requires gcc 11

Using `gcc11Stdenv` directly may cause libstdc++ mismatch errors (although unlikely here, gpu-burn being just an executable). For this reason there exists `cudaPackages_11_8.backendStdenv`, which is the same thing but uses libstdc++ compatible with the rest of nixpkgs. The name and details are subject to change, but generally we want to override the stdenv to use a compatible libstdc++
