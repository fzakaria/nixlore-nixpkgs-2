From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 21:33:58 +0000
Message-ID: <222273.rc1146891254@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1146523575@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1146523575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146891254
X-GitHub-Login: ConnorBaker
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

There's a slight issue with memory allocation due to an API change, IIRC it's the last hurdle to releasing CUDA 12 wheels: https://github.com/pytorch/pytorch/issues/91122.
