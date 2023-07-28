From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Fri, 28 Jul 2023 17:15:46 +0000
Message-ID: <245379.rc1277808888@nixpkgs.nixlore.dev>
In-Reply-To: <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.patch.954cea5708a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1277808888
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -11,6 +23,12 @@ qtModule {
>          -e '/^cmake_linguist_config_version_file.input =/ s|$$\[QT_HOST_DATA.*\]|${lib.getDev qtbase}|'
>      sed -i "src/qtattributionsscanner/qtattributionsscanner.pro" \
>          -e '/^cmake_qattributionsscanner_config_version_file.input =/ s|$$\[QT_HOST_DATA.*\]|${lib.getDev qtbase}|'
> +    sed -i "src/qdoc/qdoc.pro" \
> +        -e '/^cmake_qdoc_config_version_file.input =/ s|$$\[QT_HOST_DATA.*\]|${lib.getDev qtbase}|'

why this is not part of `lib.optionalString withClang`  so we can rebuild 0 ?
