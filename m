From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Fri, 10 Feb 2023 00:49:25 +0000
Message-ID: <214943.rc1102168423@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.bca70f06c483@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.bca70f06c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1102168423
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -65,6 +65,8 @@ let
>              url = "https://github.com/Homebrew/formula-patches/raw/c363f0edf9e90598d54bc3f4f1bacf95abbda282/qt/qt_internal_check_if_path_has_symlinks.patch";
>              sha256 = "sha256-Gv2L8ymZSbJxcmUijKlT2NnkIB3bVH9D7YSsDX2noTU=";
>            })
> +          # this patch requires postprocessing, see postPatch in qtbase.nix
> +          ./patches/qtbase-qmake-qt-prepare-tool.diff

```suggestion
          (substituteAll {
            src = ./patches/qtbase-qmake-qt-prepare-tool.diff
            NIXPKGS_QTBASE_FIND_QT_TOOL = ./patches/qtbase-qmake-qt-prepare-tool-find-qt-tool.sh
          })
```
