From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 13:09:33 +0000
Message-ID: <151909.rc775010300@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774891197@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774891197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775010300
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4019,7 +4019,16 @@ in {
>  
>    jax = callPackage ../development/python-modules/jax { };
>  
> -  jaxlib = callPackage ../development/python-modules/jaxlib { };
> +  jaxlib-bin = callPackage ../development/python-modules/jaxlib/bin.nix { };
> +
> +  jaxlib-build = callPackage ../development/python-modules/jaxlib {
> +    cudaSupport = pkgs.config.cudaSupport or false;

This is copy-paste from `tensorflow` build. Looks like it has to be this way due to missing `cudaSupport` attribute on some platforms (like `*-darwin`), see the failure @ https://github.com/NixOS/nixpkgs/runs/4626725141?check_suite_focus=true if I try to use just `pkgs.config.cudaSupport`.
