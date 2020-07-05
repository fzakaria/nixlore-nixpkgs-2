From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: add fotran build argument
Date: Sun, 05 Jul 2020 23:52:58 +0000
Message-ID: <89299.rc449932897@nixpkgs.nixlore.dev>
In-Reply-To: <89299.patch.dc5113fb0694@nixpkgs.nixlore.dev>
References: <89299@nixpkgs.nixlore.dev> <89299.patch.dc5113fb0694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89299#discussion_r449932897
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -2,27 +2,31 @@
> [...]
>  
> -  nativeBuildInputs = [ blas gfortran.cc.lib lapack python ];
> +  nativeBuildInputs = [ blas gfortran gfortran.cc.lib lapack python ];
>  
> -  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +  prePatch = ''
> +    substituteInPlace configure \
> +      --replace /bin/sh /usr/bin/python

Did you really mean to replace the shell with python?
