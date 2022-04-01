From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorchWithCuda: consistent cuda
Date: Fri, 01 Apr 2022 08:30:00 +0000
Message-ID: <166734.rc840356212@nixpkgs.nixlore.dev>
In-Reply-To: <166734.rc840178840@nixpkgs.nixlore.dev>
References: <166734@nixpkgs.nixlore.dev> <166734.rc840178840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166734#discussion_r840356212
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

oh wait... maybe I'm being an idiot. I guess this is like a let-rec binding so `cudnn` refers to the definition just prior. ok in that case nvm!
