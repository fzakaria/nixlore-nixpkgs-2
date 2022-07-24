From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osl: 1.10.9 -> 1.11.14.2
Date: Sun, 24 Jul 2022 16:08:56 +0000
Message-ID: <129248.rc928280069@nixpkgs.nixlore.dev>
In-Reply-To: <129248.patch.71d8de809316@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev> <129248.patch.71d8de809316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248#discussion_r928280069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
> @@ -1,34 +1,44 @@
> [...]
> -openimageio, llvm, boost165, flex, bison, partio, pugixml,
> -util-linux, python
> +openimageio2, llvmPackages, boost165, flex, bison, partio, pugixml,
> +util-linux, python3
>  }:
>  
>  let boost_static = boost165.override { enableStatic = true; };
>  in clangStdenv.mkDerivation rec {

Can we move this into top-level to make sure to only use this boost across the package?
