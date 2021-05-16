From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 05:04:16 +0000
Message-ID: <123197.rc633042629@nixpkgs.nixlore.dev>
In-Reply-To: <123197.patch.4c9600e1885b@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.patch.4c9600e1885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633042629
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

This fixes, or at least proceeds past, the current issue on Hydra:
```
Invalid openblas directory /nix/store/xx0m1kwdmymicwlyydqh3xb6bxzm8kyy-openblas-0.3.13
```

The configure script expects [`include/openblas_config.h`](https://github.com/microsoft/CNTK/blob/ae9c9c7c5f9e6072cc9c94c254f816dbdc1c5be6/configure#L38) by default. Not sure how this was working prior.
