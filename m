From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 22:52:54 +0000
Message-ID: <98499.rc493077433@nixpkgs.nixlore.dev>
In-Reply-To: <98499.patch.81093774683e@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev> <98499.patch.81093774683e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#discussion_r493077433
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
> @@ -3,25 +3,27 @@
> [...]
> -    + stdenv.lib.optionalString blas.isILP64
> -    ''
> -      sed -i Makeconf -e '/^FFLAGS=.*/ s/$/-fdefault-integer-8/'
> -    '';
> +  makeFlags = assert (blas.isILP64 == lapack.isILP64); [
> +    "LAPACK=-L${lapack}/lib"
> +    "BLAS=-L${blas}/lib"
> +    "PREFIX=$out"

You will need to use make syntax here, or better Nix's `${placeholder "out"}`.
