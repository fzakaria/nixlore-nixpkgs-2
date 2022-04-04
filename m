From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 00:50:59 +0000
Message-ID: <167016.rc841305651@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841295602@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841295602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841305651
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +  cutensor = buildCuTensorPackage rec {
> +    version = if cudaMajorMinorVersion == "10.1" then "1.2.2.5" else "1.3.1.3";
> +    inherit (cuTensorVersions.${version}) sha256;
> +    # This can go into generic.nix
> +    libPath = "lib/${if cudaMajorVersion == "10" then cudaMajoMinorVersion else cudaMajorVersion}";
> +  };
> +
> +  magma = pkgs.magma.override { inherit cudatoolkit; };

Mmm, I suppose. One pro of only including NVIDIA's stuff is "less packages, less maintenance". If we include third-party packages, we may end up having to maintain everyone and their grandmother's package that builds on CUDA!
