From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 23:27:09 +0000
Message-ID: <98499.rc493088339@nixpkgs.nixlore.dev>
In-Reply-To: <98499.rc493077557@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev> <98499.rc493077557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#discussion_r493088339
X-GitHub-Login: jtojnar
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

Yeah, I prefer more correct bashiness that can be replaced by nice Nixiness with structuredAttrs to less correct Nixiness that will likely be forgotten about.
