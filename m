From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Fri, 10 Feb 2023 00:51:56 +0000
Message-ID: <214943.rc1102169575@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1102169575
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -195,6 +195,11 @@ stdenv.mkDerivation rec {
>    # https://bugreports.qt.io/browse/QTBUG-97568
>    postPatch = ''
>      substituteInPlace src/corelib/CMakeLists.txt --replace /bin/ls ${coreutils}/bin/ls
> +    # patches/qtbase-qmake-qt-prepare-tool.diff
> +    substituteInPlace mkspecs/features/qt_functions.prf \
> +      --replace @@NIXPKGS_QTBASE_FIND_QT_TOOL@@ $dev/mkspecs/features/find-qt-tool.sh
> +    cp ${../patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh} mkspecs/features/find-qt-tool.sh
> +    chmod +x mkspecs/features/find-qt-tool.sh

No longer required due to the use of substituteAll
```suggestion
```
