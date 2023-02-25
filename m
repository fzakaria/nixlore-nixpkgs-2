From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 25 Feb 2023 14:57:42 +0000
Message-ID: <218265.rc1117935233@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.d378cc6fb23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1117935233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -17,16 +15,25 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs src/collectives/device/gen_rules.sh
> +    export NVCC_APPEND_FLAGS+=' --compiler-bindir=${cudatoolkit.cc}/bin'
>    '';
>  
>    makeFlags = [
> -    "CUDA_HOME=${cudatoolkit}"
> +    "CUDA_HOME=${cuda_nvcc}"
> +    "CUDA_LIB=${cuda_cudart}/lib64"

I'm still waiting for the builds to finish, but I think this works. The variable names come from `common.mk` in the nccl repo
