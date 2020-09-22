From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 23:25:14 +0000
Message-ID: <98499.rc493087749@nixpkgs.nixlore.dev>
In-Reply-To: <98499.rc493077557@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev> <98499.rc493077557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#discussion_r493087749
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
> @@ -3,25 +3,27 @@
> [...]
> +    "BLAS=-L${blas}/lib"
> +    "PREFIX=$out"
> +  ]
> +    ++ stdenv.lib.optionals blas.isILP64 [
> +      "FFLAGS=-fdefault-integer-8"
> +    ]
> +  ;
> +  NIX_LDFLAGS = "-lblas -llapack";

> For now, could you add the makeFlags containing spaces to makeFlagsArray in preBuild?

That worked. Using `makeFlagsArray` as a Nix array didn't. So we prefer setting `makeFlagsArray` in `preBuild` instead of using `makeFlags` and `NIX_LDFLAGS`? The later feels less bashy and more Nixy.
