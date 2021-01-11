From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 01:24:40 +0000
Message-ID: <108983.rc554653870@nixpkgs.nixlore.dev>
In-Reply-To: <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r554653870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation {
>    };
>  
>    buildInputs = [ blas lapack gfortran ]
> -    ++ (stdenv.lib.optionals (mpi != null) [ mpi scalapack ]);
> +    ++ (stdenv.lib.optionals useMpi [ mpi scalapack ]);

```suggestion
    ++ stdenv.lib.optionals useMpi [ mpi scalapack ];
```
