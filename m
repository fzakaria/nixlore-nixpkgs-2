From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Wed, 12 Aug 2020 18:37:38 +0000
Message-ID: <94930.rc469462969@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467461707@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r469462969
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -5,7 +5,9 @@
>  , blas
>  , lapack
>  , gfortran
> -, lapackSupport ? true }:
> +, suitesparse
> +, lapackSupport ? true
> +, kluSupport ? true }:

The biggest argument against adding "optional" dependencies by default is that it makes more fragile since there's another point of potential failure (either the dependency doesn't build, or the dependency gets bumped and is no longer compatible).

That's the concern I'm expressing. 

Unless the klu library is prone to breakages, we should probably add it.
