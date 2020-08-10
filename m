From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Mon, 10 Aug 2020 18:45:30 +0000
Message-ID: <94930.rc468105892@nixpkgs.nixlore.dev>
In-Reply-To: <94930.patch.ee6ff909a8e7@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.patch.ee6ff909a8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r468105892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -5,15 +5,20 @@
> [...]
>    pname = "sundials";
>    version = "5.3.0";
>  
> -  buildInputs = [ python ] ++ stdenv.lib.optionals (lapackSupport) [ gfortran blas lapack ];
> +  buildInputs =
> +    [ python ]
> +    ++ stdenv.lib.optionals (lapackSupport) [ gfortran blas lapack ]
> +    ++ stdenv.lib.optionals (kluSupport) [ suitesparse ];

most common formatting I see, and I find it much more readable
```suggestion
  buildInputs =[
    python
  ] ++ stdenv.lib.optionals (lapackSupport) [
    gfortran
    blas
    lapack
  ] ++ stdenv.lib.optionals (kluSupport) [
    suitesparse
  ];
```
