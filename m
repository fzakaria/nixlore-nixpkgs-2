From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmymoney: switch from qtwebkit to qtwebengine
Date: Sat, 19 Nov 2022 21:17:07 +0000
Message-ID: <201953.rc1027144372@nixpkgs.nixlore.dev>
In-Reply-To: <201953.rc1027133024@nixpkgs.nixlore.dev>
References: <201953@nixpkgs.nixlore.dev> <201953.rc1027133024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201953#discussion_r1027144372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alkimia/default.nix b/pkgs/development/libraries/alkimia/default.nix
> @@ -14,7 +14,7 @@ mkDerivation rec {
>  
>    nativeBuildInputs = [ extra-cmake-modules doxygen graphviz ];
>  
> -  buildInputs = [ qtbase qtwebkit kdelibs4support plasma-framework knewstuff kpackage ];
> +  buildInputs = [ qtbase qtwebengine kdelibs4support plasma-framework knewstuff kpackage ];

> `alkemia` seems to build even if neither `qtwebkit` nor `qtwebengine` are provided, but looking at the code, that (i.e. absence of both) seems to disable some features. Whether or not these features are needed for KMyMoney or other dependents, I don't know, thus why I didn't remove `qtwebkit` without replacement and instead replaced it by `qtwebengine`. (I hope that CMake automatically picks that up. Should probably check in the build log.)

This could be written as a comment IMO.
