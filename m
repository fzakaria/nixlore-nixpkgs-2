From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Mon, 04 Apr 2022 23:36:17 +0000
Message-ID: <167250.rc842218722@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.565201d76962@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.565201d76962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842218722
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -2,6 +2,7 @@
>  , opencv3, gtest, blas, gomp, llvmPackages, perl
>  , cudaSupport ? config.cudaSupport or false, cudatoolkit, nvidia_x11
>  , cudnnSupport ? cudaSupport, cudnn
> +, cudaCapabilities ? [ "3.7" "5.0" "6.0" "7.0" "7.5" "8.0" "8.6" ]

This is so as to remove `sm_30` from mxnet's default gencode list. The `sm_30` has been deprecated in cuda 11. I'm not inventing any naming schemes here and just using the format that the package accepts - we'll need to rework this when we introduce `config.cudaCapabilities` or anything similar
