From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:37:01 +0000
Message-ID: <218265.rc1119487621@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1117935145@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1117935145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119487621
X-GitHub-Login: samuela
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

might be worth adding a comment? this is quite subtle
