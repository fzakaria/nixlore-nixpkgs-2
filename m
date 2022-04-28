From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: use -pthread instead of -lpthread
Date: Thu, 28 Apr 2022 04:47:23 +0000
Message-ID: <170399.rc860477742@nixpkgs.nixlore.dev>
In-Reply-To: <170399.patch.235c1c17662b@nixpkgs.nixlore.dev>
References: <170399@nixpkgs.nixlore.dev> <170399.patch.235c1c17662b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170399#discussion_r860477742
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -116,6 +116,7 @@ stdenv.mkDerivation {
>      sed -i '/PATHS.*NO_DEFAULT_PATH/ d' src/corelib/Qt5CoreMacros.cmake
>      sed -i 's/NO_DEFAULT_PATH//' src/gui/Qt5GuiConfigExtras.cmake.in
>      sed -i '/PATHS.*NO_DEFAULT_PATH/ d' mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
> +    sed -i 's/-lpthread/-pthread/' mkspecs/common/linux.conf src/corelib/configure.json

Maybe add a link to upstream issue for future reference? Otherwise LGTM.
