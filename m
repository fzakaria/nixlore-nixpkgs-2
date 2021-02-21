From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.7.0 -> 10.7.1
Date: Sun, 21 Feb 2021 19:39:12 +0000
Message-ID: <113808.rc579854788@nixpkgs.nixlore.dev>
In-Reply-To: <113808.patch.312bc73b22db@nixpkgs.nixlore.dev>
References: <113808@nixpkgs.nixlore.dev> <113808.patch.312bc73b22db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113808#discussion_r579854788
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -87,7 +88,13 @@ stdenv.mkDerivation rec {
>      "-DINVENTOR_LIBRARY_RELEASE=${coin3d}/lib/libCoin.so"
>    ];
>  
> -  nativeBuildInputs =  [ cmake ];
> +  nativeBuildInputs =  [
> +    cmake
> +  ] ++ lib.optionals enableQT [
> +    wrapQtAppsHook

I don't see what needs wrapping in `geant4`. It's only a library.
