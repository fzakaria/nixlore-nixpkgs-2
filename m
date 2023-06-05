From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.18.1 -> 1.19.0
Date: Mon, 05 Jun 2023 20:16:54 +0000
Message-ID: <235474.rc1218549287@nixpkgs.nixlore.dev>
In-Reply-To: <235474.rc1218019951@nixpkgs.nixlore.dev>
References: <235474@nixpkgs.nixlore.dev> <235474.rc1218019951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235474#discussion_r1218549287
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21323,7 +21323,8 @@ with pkgs;
>    isort = with python3Packages; toPythonApplication isort;
>  
>    ispc = callPackage ../development/compilers/ispc {
> -    inherit (llvmPackages) stdenv;
> +    inherit (llvmPackages_13) stdenv;
> +    llvmPackages = llvmPackages_13;

Well spotted. I won't be able to fix/test myself until next week. At most, I could accept a patch comment
