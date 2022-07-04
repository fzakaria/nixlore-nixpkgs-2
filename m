From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 08:16:47 +0000
Message-ID: <178171.rc912744429@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc903701940@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc903701940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r912744429
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -227,6 +216,45 @@ qtModule rec {
> [...]
> +        $ninjaFlags "''${ninjaFlagsArray[@]}"
> +    )
> +
> +    # honor NIX_BUILD_CORES in recursive ninja calls
> +    export NINJAFLAGS="''${flagsArray[@]}"
> +    echo "preConfigure: setting NINJAFLAGS: $NINJAFLAGS"
> +  '';
> +  */

fixed in https://github.com/milahu/gnumake-tokenpool/commit/247c42b6ac517c3e4b45de0af22d57ad45ec44a7
in javascript, `fs.readSync` can block when the pipe is empty

now the max load is 32 == NIX_BUILD_CORES
some outliers around T=500, probably cmake, but meh

![qt6-qtwebengine-631-build log 2022-07-03 14-08-13 gz load dat plt](https://user-images.githubusercontent.com/12958815/177112524-1fd1b6c2-e8fb-45e9-aeef-e15ff0ef3f4e.png)
