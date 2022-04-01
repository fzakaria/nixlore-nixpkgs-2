From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Fri, 01 Apr 2022 08:27:30 +0000
Message-ID: <166784.rc840354284@nixpkgs.nixlore.dev>
In-Reply-To: <166784.patch.03dd3f66fb1e@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev> <166784.patch.03dd3f66fb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#discussion_r840354284
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  passthru = {
> +    inherit cudatoolkit;
> +  };

This is necessary for the `assert` in cupy/default.nix.
