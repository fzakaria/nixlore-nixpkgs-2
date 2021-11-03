From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 03 Nov 2021 11:15:48 +0000
Message-ID: <141883.rc741838640@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r741838640
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -59,13 +61,16 @@ let
>    qmakeCacheName = ".qmake.stash";
>    debugSymbols = debug || developerBuild;
>  
> -  cacheBuildPhaseResult = true; # save the result of buildPhase in a separate derivation
> -  # make easier to debug postInstall, postFixup
> +  splitBuildInstall = true;

TODO generalize this for `stdenv.mkDerivation`

useful for debugging large builds = buildPhase runs longer than 5 minutes

the option `splitBuildInstall` can be enabled to get a "development mode" for a package,
and as soon as the package is "ready for production",
we remove `splitBuildInstall` to run buildPhase and installPhase in one derivation
