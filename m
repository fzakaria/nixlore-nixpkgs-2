From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Tue, 06 Jul 2021 20:18:46 +0000
Message-ID: <128856.rc664851447@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664635809@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664635809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664851447
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -27,26 +51,35 @@ stdenv.mkDerivation rec {
> [...]
> +        "--with-zlib-include=${zlib.dev}/include"
> +        "--with-zlib-lib=-L${zlib}/lib -lz"
> +      '' else ""}
> +      "--with-blas=1"
> +      "--with-lapack=1"
>      )
>    '';
> +  configureScript = "python ./configure";

But then configure would run twice, once from preConfigure (with python) and once from Configure (with bash)?

Imho the current form looks exactly like petsc intends it to be used.
