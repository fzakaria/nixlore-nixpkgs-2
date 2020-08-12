From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Wed, 12 Aug 2020 08:50:30 +0000
Message-ID: <94930.rc469106342@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467461707@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r469106342
X-GitHub-Login: doronbehar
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

Via some conditionals, it could be disabled only for `python2Packages.scikits-odes` :) but TBH I wouldn't see benefit in this effort - according to `git grep`, there are no reverse dependencies of `python2Packages.scikits-odes` available, and Python 2 is EOL (!!). `python3Packages.scikits-odes` builds fine.

> are the klu related packages likely to break the build?

What do you mean @jonringer?
