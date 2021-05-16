From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 22:44:32 +0000
Message-ID: <123197.rc633149395@nixpkgs.nixlore.dev>
In-Reply-To: <123197.rc633042629@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.rc633042629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633149395
X-GitHub-Login: austinbutler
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

Seems you are correct, removed this in favor of `openblas.dev`.
