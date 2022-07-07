From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Thu, 07 Jul 2022 00:39:40 +0000
Message-ID: <180252.rc915354453@nixpkgs.nixlore.dev>
In-Reply-To: <180252.rc914358275@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.rc914358275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r915354453
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -19,33 +33,49 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  desktopItemGTK = mkDesktopItem "trackma-gtk" "Trackma (GTK)" "Trackma Updater (Gtk-frontend)" false;
> +  desktopItemCurses = mkDesktopItem "trackma-curses" "Trackma (ncurses)" "Trackma Updater (ncurses frontend)" true;
> +
> +  postInstall = ''
> +    install -Dvm444 $src/$pname/data/icon.png $out/share/pixmaps/$pname.png
> +    ${lib.optionalString withQt "install -Dvm444 $desktopItemQt/share/applications/* -t $out/share/applications/"}
> +    ${lib.optionalString withGtk "install -Dvm444 $desktopItemGTK/share/applications/* -t $out/share/applications/"}
> +    ${lib.optionalString withCurses "install -Dvm444 $desktopItemCurses/share/applications/* -t $out/share/applications/"}

This is a serious problem on Nixpkgs, to be honest.
Many utilities are created in a pattern recognition basis. Creating scripts and other configuration files is such a repetitive and template-able task, and Nixpkgs evolve in order to create such special packages/functions.

It is a bit harder to document those organic functionalities in a motivated way.

For now they are discovered by grepping the codebase and reading it.
