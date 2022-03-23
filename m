From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 03:22:07 +0000
Message-ID: <165226.rc832812031@nixpkgs.nixlore.dev>
In-Reply-To: <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832812031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinjar.nix b/pkgs/development/python-modules/skein/skeinjar.nix
> @@ -1,21 +1,19 @@
> [...]
> -  skeinRepo = callPackage ./skeinrepo.nix { inherit src version; };
> -in
>  stdenv.mkDerivation rec {
>    pname = "skein.jar";
> +  inherit version;
>  
> -  inherit version src;
> +  src = fetchurl {

Please use fetchPypi. Why can't we build from source?
