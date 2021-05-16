From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 21:25:36 +0000
Message-ID: <123197.rc633141486@nixpkgs.nixlore.dev>
In-Reply-To: <123197.rc633042629@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.rc633042629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633141486
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cntk/default.nix b/pkgs/applications/science/math/cntk/default.nix
> @@ -73,6 +76,9 @@ in stdenv.mkDerivation rec {
>        ln -s ${cudnn}/include cuda
>        export configureFlags="$configureFlags --with-cudnn=$PWD"
>      ''}
> +    
> +    # Looks for openblas header by default, but we include compiled openblas
> +    substituteInPlace ../configure --replace "include/openblas_config.h" "lib/libblas.so"

if it needs both headers and library... then that will be more difficult
