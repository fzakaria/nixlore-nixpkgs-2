From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Thu, 08 Jul 2021 15:29:16 +0000
Message-ID: <129662.rc666300921@nixpkgs.nixlore.dev>
In-Reply-To: <129662.rc666286173@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev> <129662.rc666286173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#discussion_r666300921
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

I see that it triggers a lot of rebuilds ... :grimacing: I guess having those bindings does not cause any harm (except a slightly larger file), but I can also move this to a new attribute. Should we get more feedback here on such a central component?
