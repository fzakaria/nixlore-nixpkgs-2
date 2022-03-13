From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sun, 13 Mar 2022 20:52:38 +0000
Message-ID: <153542.rc825502418@nixpkgs.nixlore.dev>
In-Reply-To: <153542.rc822124284@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.rc822124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r825502418
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -119,6 +119,12 @@ stdenv.mkDerivation rec {
> [...]
>        done
>        mv pkg/builds/cuda_nvcc/nvvm $out/nvvm
> +
> +      mv pkg/builds/cuda_sanitizer_api $out/cuda_sanitizer_api
> +      ln -s $out/cuda_sanitizer_api/compute-sanitizer/compute-sanitizer $out/bin/compute-sanitizer
> +
> +      mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
> +      mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64

The package structure is a bit different in 10.x, so it doesn't seem like a simple matter of changing the `versionAtLeast` bound. For now I'll focus on getting the compute-sanitizer binary working as expected (without needing to set `LD_LIBRARY_PATH`)
