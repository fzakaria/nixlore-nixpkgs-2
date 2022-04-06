From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Wed, 06 Apr 2022 06:32:20 +0000
Message-ID: <167016.rc843513901@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc843183839@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc843183839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r843513901
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -0,0 +1,34 @@
> [...]
> +package set to make it the default. This guarantees you get a consistent package
> +set.
> +```nix
> +mypkg = let
> +  cudaPackages = cudaPackages_11_5.overrideScope' (final: prev {
> +    cudnn = prev.cudnn_8_3_2;
> +  }});
> +in callPackage { inherit cudaPackages; };

Actually, since the set is so small and there are no dependency chains, there isn't really. Even so, I think we should use this, to ensure people learn that they need to override package set this way, as it would guarantee a deep override.
