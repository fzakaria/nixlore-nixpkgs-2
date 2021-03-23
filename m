From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix path to qdbus
Date: Tue, 23 Mar 2021 10:36:20 +0000
Message-ID: <117324.rc599450676@nixpkgs.nixlore.dev>
In-Reply-To: <117324.rc599445571@nixpkgs.nixlore.dev>
References: <117324@nixpkgs.nixlore.dev> <117324.rc599445571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117324#discussion_r599450676
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -53,9 +53,10 @@ mkDerivation {
> [...]
>    ];
>  
> +  # QT_INSTALL_BINS refers to qtbase, and qdbus is in qttools
>    postPatch = ''
> -    substituteInPlace wallpapers/image/wallpaper.knsrc.cmake \
> -      --replace '@QtBinariesDir@/qdbus' ${getBin qttools}/bin/qdbus
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'query_qmake(QtBinariesDir QT_INSTALL_BINS)' 'set(QtBinariesDir "${lib.getBin qttools}/bin/qdbus")'

Because I manually redid something that was otherwise tested in a different commit. Fixed.
