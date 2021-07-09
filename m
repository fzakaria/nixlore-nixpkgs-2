From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Fri, 09 Jul 2021 08:37:20 +0000
Message-ID: <129662.rc666776677@nixpkgs.nixlore.dev>
In-Reply-To: <129662.rc666286173@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev> <129662.rc666286173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#discussion_r666776677
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation {
>      ++ optional withDoc "info"; # it's dev-doc only
>    outputBin = "dev"; # fftw-wisdom
>  
> +  nativeBuildInputs = [ gfortran ];

Except the rebuilds I don't see any reason. If adding this as an optional attribute, we get the Fortran bindings on top, but they live in the same *.so files, so it would be somehow redundant. Then again, there is `fftwFloat` `fftwLongDouble`. How would we deal with the Fortran bindings then? `fftwLongDoubleFortran`, `fftwFloatFortran` etc?
