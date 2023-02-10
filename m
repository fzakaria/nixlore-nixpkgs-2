From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Fri, 10 Feb 2023 00:58:34 +0000
Message-ID: <214943.rc1102172609@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1102172609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff
> @@ -0,0 +1,41 @@
> [...]
> +             instloc = $$5
> +         }
> +-        cmd = $$instloc/$$2
> +-        exists($${cmd}.pl) {
> +-            $${1}_EXE = $${cmd}.pl
> +-            cmd = perl -w $$system_path($${cmd}.pl)
> ++        # ${qtbase.dev}/mkspecs/features/find-qt-tool.sh
> ++        find_qt_tool = @@NIXPKGS_QTBASE_FIND_QT_TOOL@@

substituteAll expects a single `@`
```suggestion
+        find_qt_tool = @NIXPKGS_QTBASE_FIND_QT_TOOL@
```
