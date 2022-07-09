From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Sat, 09 Jul 2022 22:57:53 +0000
Message-ID: <180252.rc917316735@nixpkgs.nixlore.dev>
In-Reply-To: <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r917316735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -19,36 +31,46 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  preFixup = ''
> -    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  desktopItems = lib.optional withQT (mkDesktopItem "trackma-qt" "Trackma (Qt)" "Trackma Updater (Qt-frontend)" false)
> +    ++ lib.optional withGTK (mkDesktopItem "trackma-gtk" "Trackma (GTK)" "Trackma Updater (Gtk-frontend)" false)
> +    ++ lib.optional withCurses (mkDesktopItem "trackma-curses" "Trackma (ncurses)" "Trackma Updater (ncurses frontend)" true);
> +
> +  postInstall = ''
> +    install -Dvm444 $src/$pname/data/icon.png $out/share/pixmaps/$pname.png

```suggestion
    install -Dvm444 $src/trackma/data/icon.png $out/share/pixmaps/trackma.png
```
