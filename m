From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorchWithCuda: consistent cuda
Date: Fri, 01 Apr 2022 02:14:46 +0000
Message-ID: <166734.rc840178840@nixpkgs.nixlore.dev>
In-Reply-To: <166734.patch.2bfcff960995@nixpkgs.nixlore.dev>
References: <166734@nixpkgs.nixlore.dev> <166734.patch.2bfcff960995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166734#discussion_r840178840
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8360,9 +8360,17 @@ in {
> [...]
>  
> -  pytorch = callPackage ../development/python-modules/pytorch {
> -    cudaSupport = pkgs.config.cudaSupport or false;
> -  };
> +  pytorch =
> +    let
> +      cudnn = pkgs.cudnn_8_3_cudatoolkit_11;
> +      cudatoolkit = cudnn.cudatoolkit;

IIUC `pkgs.cudnn_8_3_cudatoolkit_11` will pull in cudatoolkit_11_5 and `cudnn.cudatoolkit` will pull in `cudatoolkit_10_1`. Just as a heads up.

This is still strictly better than broken, but worth noting that it still does pull in multiple CUDA versions AFAIU
