From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 11:35:49 +0000
Message-ID: <166276.rc838438044@nixpkgs.nixlore.dev>
In-Reply-To: <166276.rc838233339@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev> <166276.rc838233339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#discussion_r838438044
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1956,10 +1956,10 @@ in {
> [...]
>  
>    cupy = callPackage ../development/python-modules/cupy {
> -    cudatoolkit = pkgs.cudatoolkit_11;
> -    cudnn = pkgs.cudnn_8_1_cudatoolkit_11;
> -    nccl = pkgs.nccl_cudatoolkit_11;
> -    cutensor = pkgs.cutensor_cudatoolkit_11;
> +    cudatoolkit = pkgs.cudatoolkit_11_4;
> +    cudnn = pkgs.cudnn_8_3_cudatoolkit_11_4;

The position is arguable, but such breakage appears to be desirable: if we pin `11_4` it'll work and we can forget about it; if we pin the major, a later breakage would be an automatic signal that (there's been a relevant change and) something requires our attendance. The latter (I think) is better than the former in that we avoid a proliferation of dozens of cuda-cudnn-etc instances

- - -

What we really need is automatic checks for cuda-related (thus unfree) packages so that this "signal" gets through immediately. By the way, we're discussing that in [#cuda:nixos.org](https://matrix.to/#/#cuda:nixos.org) which you are welcome to join. We have made some first little steps in that direction: [1](https://github.com/samuela/nixpkgs-upkeep), [2](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree)
