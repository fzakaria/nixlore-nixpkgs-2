From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 01:32:54 +0000
Message-ID: <117881.rc612877574@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc612834194@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc612834194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612877574
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,199 @@
> [...]
> +#   * LAPACK: 3.9.0
> +
> +# Ensure BLAS and Lapack integer size compatibility.
> +assert (blas.isILP64 == lapack.isILP64);
> +
> +let
> +  # Needed to explicitly link OpenBLAS_jll to the shared library.
> +  openblas = pkgs.openblas.override { blas64 = blas.isILP64; };

Same query as above for `1.0.nix`.
