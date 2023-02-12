From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Sun, 12 Feb 2023 16:12:48 +0000
Message-ID: <214943.rc1103829352@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.bca70f06c483@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.bca70f06c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1103829352
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -65,6 +67,11 @@ let
>              url = "https://github.com/Homebrew/formula-patches/raw/c363f0edf9e90598d54bc3f4f1bacf95abbda282/qt/qt_internal_check_if_path_has_symlinks.patch";
>              sha256 = "sha256-Gv2L8ymZSbJxcmUijKlT2NnkIB3bVH9D7YSsDX2noTU=";
>            })
> +          (substituteAll {
> +            src = ./patches/qtbase-qmake-qt-prepare-tool.diff;
> +            findQtTool = writeShellScript "find-qt-tool.sh" (

todo: add `find-qt-tool` to `qt6.qtbase` passthru, so other tools can use it

todo: add `exec-qt-tool` for tools like `qtcreator`, see https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1427069057

exec-qt-tool

```sh
tool_file=$(find-qt-tool "$1" "$2")
if [ -n "$tool_file" ]; then
  shift 2
  exec "$tool_file" "$@"
fi
echo "not found qt tool: $*" >&2
exit 127
```

both tools should be installed to `${qt6.qtbase.dev}/bin` (next to `qmake`)
so maybe use hidden names like `.find-qt-tool`
