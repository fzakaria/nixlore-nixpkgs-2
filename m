From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 04:19:22 +0000
Message-ID: <165226.rc832833144@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc832812031@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc832812031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832833144
X-GitHub-Login: illustris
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

Can't use `fetchPypi` here. It only downloads the source code. We are building the python module from source in [skein/default.nix](https://github.com/NixOS/nixpkgs/pull/165226/files#diff-86ca46f8580a8a9246614cee5e1fdba5b0a78aef74ab8ae283fe9fa6b588d2fe). In this file [(skein/skeinjar.nix)](https://github.com/NixOS/nixpkgs/pull/165226/files#diff-6d9fd5cfe0ab3322d01a11c07142311d2199da43f77dac9ea78d95aa1e6f4dd5) we're only extracting a jar file from the prebuilt whl.

As Jon mentioned in https://github.com/NixOS/nixpkgs/commit/b9aacdf39e3c2075f7155ba87165e58933ba52ed, maven builds don't always produce the same hash. Until we have a better way of doing maven builds on nix, we'll have to use pebuilt jars.
