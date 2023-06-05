From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: 1.18.1 -> 1.19.0
Date: Mon, 05 Jun 2023 12:42:29 +0000
Message-ID: <235474.rc1218019951@nixpkgs.nixlore.dev>
In-Reply-To: <235474.patch.56c79e60ce4b@nixpkgs.nixlore.dev>
References: <235474@nixpkgs.nixlore.dev> <235474.patch.56c79e60ce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235474#discussion_r1218019951
X-GitHub-Login: thoughtpolice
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

The 0.19.0 release is based on LLVM 14, is it not? https://github.com/ispc/ispc/releases/tag/v1.19.0
