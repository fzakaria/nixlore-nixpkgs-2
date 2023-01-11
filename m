From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6, python3Packages.pyqt6: unbreak on darwin
Date: Wed, 11 Jan 2023 00:46:33 +0000
Message-ID: <204724.rc1066475966@nixpkgs.nixlore.dev>
In-Reply-To: <204724.rc1066461383@nixpkgs.nixlore.dev>
References: <204724@nixpkgs.nixlore.dev> <204724.rc1066461383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204724#discussion_r1066475966
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -222,8 +222,8 @@ stdenv.mkDerivation rec {
>      "-DQT_FEATURE_journald=ON"
>      "-DQT_FEATURE_vulkan=ON"
>    ] ++ lib.optionals stdenv.isDarwin [
> -    # build as a set of dynamic libraries
> -    "-DFEATURE_framework=OFF"

qmake generates erroneous link args (e.g. `-lQtNetwork.1`) when not building as frameworks on darwin, so I don't have much choice...
