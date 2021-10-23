From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 23 Oct 2021 20:43:18 +0000
Message-ID: <141883.rc735018644@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735003485@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735003485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r735018644
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,451 @@
> [...]
> +    set -o xtrace # debug
> +
> +    # debug
> +    echo "postInstall: pwd = $(pwd)"
> +    echo "postInstall: find mkspecs"
> +    find mkspecs
> +    echo "postInstall: find build/mkspecs"
> +    find build/mkspecs

sorry for the delay ... the build should work with c17158f
last error was `failed to produce output path for output 'bin'` - should be fixed

now should also build tests and examples
some tests will fails due to FHS paths (/bin/bash etc) ...
WIP @ upstream issue https://bugreports.qt.io/browse/QTBUG-97568
