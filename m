From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 10:35:47 +0000
Message-ID: <167016.rc841201595@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841201595
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,137 @@
> [...]
> +    "11.5" = ../development/compilers/cudatoolkit/redist/manifests/redistrib_11.5.2.json;
> +    "11.6" = ../development/compilers/cudatoolkit/redist/manifests/redistrib_11.6.2.json;
> +  };
> +
> +  buildCudaPackage = pkgs.callPackage ../development/compilers/cudatoolkit/common.nix;
> +
> +  # Classic cudatoolkit packages that contain everything that is in redist.
> +  cudatoolkitVersions = {

prefer to put this in a toml file so it can be easily updated both by human and script
