From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Wed, 09 Feb 2022 11:47:16 +0000
Message-ID: <155108.rc802577222@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.1d35ac84ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r802577222
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  nativeBuildInputs = [ cmake gfortran swig ];
> +
> +  buildInputs = [ blas boost lapack suitesparse ] ++ lib.optionals withMPI [ mpi ];
> +
> +  preConfigure = if withMPI then
> +    ''cmakeFlagsArray+=(${flagsBase} ${flagsParallel})''
> +  else
> +    ''cmakeFlagsArray+=(${flagsBase})'';

```suggestion
  preConfigure =
    if withMPI then ''
      cmakeFlagsArray+=(${flagsBase} ${flagsParallel})
    ''
    else ''
      cmakeFlagsArray+=(${flagsBase})
    '';
```
