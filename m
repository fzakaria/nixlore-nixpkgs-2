From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 23:54:47 +0000
Message-ID: <98499.rc493096867@nixpkgs.nixlore.dev>
In-Reply-To: <98499.patch.81093774683e@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev> <98499.patch.81093774683e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#discussion_r493096867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
> @@ -31,12 +41,15 @@ stdenv.mkDerivation {
> [...]
> +  buildInputs = [ gfortran ];
> +
> +  nativeBuildInputs = [ which ];
>  
>    meta = with stdenv.lib; {
>      description = "Library for fast updating of qr and cholesky decompositions";
>      homepage = "https://sourceforge.net/projects/qrupdate/";
>      license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
