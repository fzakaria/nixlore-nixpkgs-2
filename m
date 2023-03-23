From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 19:23:11 +0000
Message-ID: <222273.rc1146717166@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1146523575@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1146523575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146717166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -49,9 +55,7 @@ let
>    inherit (cudaPackages) cudatoolkit cudaFlags cudnn nccl;
>  in
>  
> -# assert that everything needed for cuda is present and that the correct cuda versions are used
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> -                        in majorIs == "9" || majorIs == "10" || majorIs == "11");
> +assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");

Upstream doesn't specify version constraints in CMakeLists.txt when looking up `CUDAToolkit`: https://github.com/pytorch/pytorch/blob/5f57b363184cbb330551cc7fdee820b7067ac6fd/cmake/public/cuda.cmake#L57
They do assert the `>= 11` upperbound: https://github.com/pytorch/pytorch/blob/5f57b363184cbb330551cc7fdee820b7067ac6fd/cmake/public/cuda.cmake#L71

I assume pytorch should work with cuda 12 now, so we can have a follow-up PR bumping the default `cudaPackages` major version. Since this would involve a lot of extra testing, I would leave the current PR as is.

Tracking in https://github.com/NixOS/nixpkgs/issues/222778
