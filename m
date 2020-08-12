From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Wed, 12 Aug 2020 20:48:57 +0000
Message-ID: <94930.rc469537921@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467461707@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r469537921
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

> either the dependency doesn't build

`suitesparse` is what provides KLU support for sundials (IDK what that even means). [Suitesparse](https://github.com/DrTimothyAldenDavis/SuiteSparse) seems well maintained to me, both upstream and [at Nixpkgs](https://github.com/NixOS/nixpkgs/blob/800d9e77fe80c98b93e60a33e803f10d477f0664/pkgs/development/libraries/science/math/suitesparse/default.nix#L60-L61).

> or the dependency gets bumped and is no longer compatible

The best we can do is to trust Sundials to test it with the current versions of suitesparse we ship. @GuillaumeDesforges perhaps it'll be nice to note in a comment near the conditional `kluSupport`, that this feature is tested by upstream according to the [INSTALL_GUIDE.pdf](https://raw.githubusercontent.com/LLNL/sundials/master/INSTALL_GUIDE.pdf), section 1.1.4. Currently they write there:

> The KLU libraries are part of SuiteSparse, a suite of sparse matrix software, available from the TexasA&M University website:http://faculty.cse.tamu.edu/davis/suitesparse.html.sundialshasbeen tested with SuiteSparse version 5.3.0

While we ship version 5.7.2 of suitesparse, so IDK :ok_woman:.

As a side note, I also support enabling this feature by default, for GNU Octave 6.0.0 which is about to be released. It will require this feature as well from this major version of sundials (5) . Currently Octave uses an old version of sundials with this feature enabled as well, see https://github.com/NixOS/nixpkgs/pull/79864/files#diff-a71f6e05947eac8bd8360ddb7faa9693 .
