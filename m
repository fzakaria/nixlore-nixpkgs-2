From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 06:23:15 +0000
Message-ID: <151909.rc774891888@nixpkgs.nixlore.dev>
In-Reply-To: <151909.patch.6469f597fb6d@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.patch.6469f597fb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r774891888
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4019,7 +4019,16 @@ in {
> [...]
>  
> -  jaxlib = callPackage ../development/python-modules/jaxlib { };
> +  jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
> +
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +    cudaSupport = pkgs.config.cudaSupport or false;
> +    cudatoolkit = pkgs.cudatoolkit_11_2;
> +    cudnn = pkgs.cudnn_cudatoolkit_11_2;

Is there a reason to pin this on 11.2 in particular? Why not `pkgs.cudatoolkit`?
