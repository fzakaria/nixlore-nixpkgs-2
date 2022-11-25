From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 11:20:40 +0000
Message-ID: <202015.rc1032356232@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032356232
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -178,8 +194,13 @@ stdenv.mkDerivation rec {
> [...]
>    # https://bugreports.qt.io/browse/QTBUG-97568
> +  # https://gitlab.kitware.com/cmake/cmake/-/issues/23251
>    postPatch = ''
>      substituteInPlace src/corelib/CMakeLists.txt --replace /bin/ls ${coreutils}/bin/ls
> +    substituteInPlace CMakeLists.txt \
> +      --replace "qt_internal_check_if_path_has_symlinks(" "#"
> +    substituteInPlace cmake/QtAutoDetect.cmake \
> +      --replace "/usr/bin/xcrun --sdk" "echo ${stdenv.targetPlatform.darwinSdkVersion} #"

FYI, we have a stubbed xcrun under `xcbuild` which prints our SDK version; we could just include that in nativeBuildInputs.

I'm also fine with a substitution like this but it might be less stable.
