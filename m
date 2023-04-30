From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1: init at 12.1.1; cudnn: don't break cudaPackages
Date: Sun, 30 Apr 2023 19:43:37 +0000
Message-ID: <227962.rc1181284282@nixpkgs.nixlore.dev>
In-Reply-To: <227962.rc1176925918@nixpkgs.nixlore.dev>
References: <227962@nixpkgs.nixlore.dev> <227962.rc1176925918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227962#discussion_r1181284282
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6543,6 +6543,7 @@ with pkgs;
>    cudaPackages_11 = cudaPackages_11_7;
>  
>    cudaPackages_12_0 = callPackage ./cuda-packages.nix { cudaVersion = "12.0"; };
> +  cudaPackages_12_1 = callPackage ./cuda-packages.nix { cudaVersion = "12.1"; };
>    cudaPackages_12 = cudaPackages_12_0;

Still waiting on a version of CUDNN for CUDA 12.1, so I didn't want to make it the default since that's a large component of the ecosystem.

I don't know that we have any written guidance on changing default versions if it would cause breakages (e.g. anything building with CUDA 12 which requires CUDNN would no longer compile).
