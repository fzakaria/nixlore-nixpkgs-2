From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Mon, 27 Feb 2023 11:29:30 +0000
Message-ID: <217883.rc1118616639@nixpkgs.nixlore.dev>
In-Reply-To: <217883.patch.33a700b406d0@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev> <217883.patch.33a700b406d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#discussion_r1118616639
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22225,12 +22225,15 @@ with pkgs;
>    # Default libGLU
>    libGLU = mesa_glu;
>  
> -  mesa = callPackage ../development/libraries/mesa {
> -    llvmPackages = llvmPackages_15;
> -    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +  mesa_22 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/22.nix {

why `apple_sdk_11_0` including for linux envs?
