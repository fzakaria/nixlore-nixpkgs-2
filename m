From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Tue, 11 Jul 2023 15:21:00 +0000
Message-ID: <235226.rc1259900148@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1259900148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/remove-unsupport-cc.patch b/pkgs/development/libraries/catboost/remove-unsupport-cc.patch
> @@ -0,0 +1,532 @@
> [...]
> +--- a/catboost/cuda/ctrs/CMakeLists.linux-aarch64-cuda.txt
> ++++ b/catboost/cuda/ctrs/CMakeLists.linux-aarch64-cuda.txt
> +@@ -63,8 +63,8 @@ target_cuda_flags(catboost-cuda-ctrs
> +   --ptxas-options=-v
> +   -gencode=arch=compute_80,code=sm_80
> +   -gencode=arch=compute_86,code=sm_86
> +-  -gencode=arch=compute_89,code=sm_89
> +-  -gencode=arch=compute_90,code=sm_90

Are we removing the same two lines from all files? Wouldn't it be simpler to just code that in bash instead of a patch?
