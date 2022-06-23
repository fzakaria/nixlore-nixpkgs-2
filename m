From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Thu, 23 Jun 2022 12:15:02 +0000
Message-ID: <178397.rc904944861@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904422633@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904422633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904944861
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -33,20 +33,15 @@ buildPythonPackage rec {
> [...]
> -  ];
> -
> -  propagatedBuildInputs = [
> -    cudatoolkit
> +  buildInputs = [
> +    cudaPackages.cudatoolkit
>      cudaPackages.cudnn
>      cudaPackages.tensorrt

Right, it's the same: `pkgs/development/libraries/science/math/tensorrt/default.nix` is exposed in `cuda-packages.nix` rather than `all-packages.nix`. This simply repeats the pattern of `cudnn` (which is also defined in `development/libraries/sciences/math/...` but exposed in `cuda-packages.nix`) and `cutensor`. I think the attribute paths we have now are "correct" and we should later change the filesystem paths to reflect the attributes

No changes of this sort needed in the current PR though, I think
