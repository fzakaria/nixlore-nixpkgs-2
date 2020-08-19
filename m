From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Wed, 19 Aug 2020 08:31:14 +0000
Message-ID: <94930.rc472856853@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467461707@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r472856853
X-GitHub-Login: GuillaumeDesforges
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

I don't understand the issue. As with most nixpkgs packages, if sundials requires a bumped version of suitesparse we can just upgrade suitesparse, and if it breaks other packages we can create another bumped package like `suitesparse_X_X_X` (like in the Haskell infrastructure where multiple versions of a package live).

> Suitesparse seems well maintained to me, both upstream and at Nixpkgs.

Agreed, I would have been more concerned if it wasn't the case but it seems we are relatively safe here
