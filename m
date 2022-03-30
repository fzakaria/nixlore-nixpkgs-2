From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 07:58:56 +0000
Message-ID: <166276.rc838232434@nixpkgs.nixlore.dev>
In-Reply-To: <166276.patch.93efd5fc3527@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev> <166276.patch.93efd5fc3527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#discussion_r838232434
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1956,10 +1956,10 @@ in {
>    cufflinks = callPackage ../development/python-modules/cufflinks { };
>  
>    cupy = callPackage ../development/python-modules/cupy {
> -    cudatoolkit = pkgs.cudatoolkit_11;
> -    cudnn = pkgs.cudnn_8_1_cudatoolkit_11;
> -    nccl = pkgs.nccl_cudatoolkit_11;
> -    cutensor = pkgs.cutensor_cudatoolkit_11;
> +    cudatoolkit = pkgs.cudatoolkit_11_4;

Should we try `pkgs.cudnn_8_3_cudatoolkit_11.cudatoolkit` (it's part of passthru). This is additional complexity, but I think this what we want to stay consistent here

(@SuperSandro2000, you've been giving me a good advice on organization of things, what would you say?)
