From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Wed, 27 Apr 2022 00:10:06 +0000
Message-ID: <169623.rc859252649@nixpkgs.nixlore.dev>
In-Reply-To: <169623.rc859250194@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev> <169623.rc859250194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#discussion_r859252649
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -1,10 +1,14 @@
> [...]
> +  cudaSupport ? false, cudaPackages }:
>  
> -assert !cudaSupport || cudatoolkit != null;
> +assert cudaSupport -> cudaPackages != { };
>  
> -let boost_static = boost17x.override { enableStatic = true; };
> +let
> +  boost_static = boost17x.override { enableStatic = true; };

oh oops just saw that this was necessary before... wait why is it necessary? does colmap support building against shared boost libs?
