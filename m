From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Thu, 01 Jul 2021 16:07:42 +0000
Message-ID: <128856.rc662420563@nixpkgs.nixlore.dev>
In-Reply-To: <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.patch.cf4b4bdbeafd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r662420563
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +53,35 @@ stdenv.mkDerivation rec {
> [...]
> -      "--CC=$CC"
> -      "--with-cxx=$CXX"
> -      "--with-fc=$FC"
> -      "--with-mpi=0"
> +      ${if !mpiSupport then ''
> +        "--CC=$CC"
> +        "--with-cxx=$CXX"
> +        "--with-fc=$FC"

Should there be a non-Fortran build? (I don't know nixpkgs priorities; many users don't need Fortran.)
