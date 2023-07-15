From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypre: init at 2.28.0, add as a dependency to petsc
Date: Sat, 15 Jul 2023 21:44:31 +0000
Message-ID: <240611.rc1264572177@nixpkgs.nixlore.dev>
In-Reply-To: <240611.patch.016e0f889fed@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev> <240611.patch.016e0f889fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611#discussion_r1264572177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -68,6 +69,10 @@ stdenv.mkDerivation rec {
>        ''}
>        "--with-blas=1"
>        "--with-lapack=1"
> +      ${lib.optionalString withHypre ''

Can you convert this to use configureFlags nix attribute instead of the bash variable?
