From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Tue, 17 Nov 2020 12:38:27 +0000
Message-ID: <103783.rc525122238@nixpkgs.nixlore.dev>
In-Reply-To: <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev> <103783.patch.ba9d95ca8f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#discussion_r525122238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.0.nix b/pkgs/development/compilers/julia/1.0.nix
> @@ -1,9 +1,213 @@
> [...]
> +
> +  # We assert that compatible blas and lapack are used.
> +  buildInputs = assert (blas.isILP64 == lapack.isILP64); [
> +    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
> +    pcre2.dev blas lapack openlibm openspecfun readline utf8proc
> +    zlib
> +  ]
> +  ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]

```suggestion
  ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
```
