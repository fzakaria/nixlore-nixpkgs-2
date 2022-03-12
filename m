From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudatoolkit: expose compute-sanitizer, nsys utilities
Date: Sat, 12 Mar 2022 00:54:39 +0000
Message-ID: <153542.rc825215811@nixpkgs.nixlore.dev>
In-Reply-To: <153542.rc822124284@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev> <153542.rc822124284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542#discussion_r825215811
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

Thanks, I think you're right that we can support nsys for >=10.0 and [compute-sanitizer for >=10.1](https://docs.nvidia.com/compute-sanitizer/ReleaseNotes/index.html#updates-2019-1).
