From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 14:00:53 +0000
Message-ID: <167016.rc841773240@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841773240
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4620,59 +4620,23 @@ with pkgs;
> [...]
> -    cutensor_cudatoolkit_11_0
> -    cutensor_cudatoolkit_11_1
> -    cutensor_cudatoolkit_11_2
> -    cutensor_cudatoolkit_11_3
> -    cutensor_cudatoolkit_11_4;
> -
> -  cutensor = cutensor_cudatoolkit_10;
> +  cudaPackages_10_0 = callPackage ./cuda-packages.nix { cudaVersion = "10.0"; };

might actually remove the versioned attributes here, and add `cudaVersion` to the package set so you can just use `overrideScope'` for selecting a cuda(toolkit) version.
