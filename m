From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Fri, 28 Jul 2023 17:39:11 +0000
Message-ID: <245379.rc1277905050@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1277808888@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1277808888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1277905050
X-GitHub-Login: OPNA2608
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

Low rebuild amount isn't really a concern for me with this PR. We haven't had Qt5 `qdoc` in a long time, I don't need this available ASAP, and none of my Lomiri packages have been written with a functioning `qdoc` in mind anyway.

In other packages, hiding non-conditional patches behind conditionals is usually frowned upon AFAICT. Increases risk of bitrotting when the patching only happens *sometimes*, or even *rarely*.
