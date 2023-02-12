From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Sun, 12 Feb 2023 15:16:00 +0000
Message-ID: <214943.rc1103820640@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.fed8b1b6ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1103820640
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff b/pkgs/development/libraries/qt-6/patches/qtbase-qmake-qt-prepare-tool.diff
> @@ -0,0 +1,41 @@
> [...]
> ++            $${1}_EXE = $${cmd}
> ++            cmd = perl -w $$system_path($${cmd})
> +         } else: contains(QMAKE_HOST.os, Windows) {
> +-            $${1}_EXE = $${cmd}.exe
> +-            cmd = $$system_path($${cmd}.exe)
> ++            # exe
> ++            cmd = $$system("$${find_qt_tool} $${2}.exe $${instloc}")
> ++            $${1}_EXE = $${cmd}

note, this is never used because nixpkgs dont run on windows
