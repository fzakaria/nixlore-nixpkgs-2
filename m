From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 17:05:19 +0000
Message-ID: <155108.rc800870633@nixpkgs.nixlore.dev>
In-Reply-To: <155108.rc800255115@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.rc800255115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800870633
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  nativeBuildInputs = [ cmake gfortran swig ];
> +
> +  buildInputs = [ blas boost lapack suitesparse ] ++ lib.optionals withMPI [ mpi ];
> +
> +  preConfigure = if withMPI then
> +                   ''cmakeFlagsArray+=(${flagsBase} ${flagsParallel})''
> +                 else
> +                   ''cmakeFlagsArray+=(${flagsBase})'';

The reason is that the flags include spaces. Using cmakeFlags results in errors.
