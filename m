From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 25 Feb 2023 14:56:54 +0000
Message-ID: <218265.rc1117935145@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1117935145
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -17,16 +15,25 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ cudatoolkit ];
> +  buildInputs = [
> +    cuda_cudart
> +  ];
>  
>    preConfigure = ''
>      patchShebangs src/collectives/device/gen_rules.sh
> +    export NVCC_APPEND_FLAGS+=' --compiler-bindir=${cudatoolkit.cc}/bin'

This is to workaround nccl appending `-ccbin $(CXX)`: https://github.com/NVIDIA/nccl/blob/f3d51667838f7542df8ea32ea4e144d812b3ed7c/makefiles/common.mk#L65
Our `cuda_nvcc` setup-hook uses `NVCC_PREPEND_FLAGS`. NVCC ends up using the last `-ccbin` specified on the command line
