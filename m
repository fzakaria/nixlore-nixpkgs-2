From: "toyo-chi" <toyo-chi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Wed, 06 Jul 2022 22:35:18 +0000
Message-ID: <180252.rc915307486@nixpkgs.nixlore.dev>
In-Reply-To: <180252.rc914358275@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.rc914358275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r915307486
X-GitHub-Login: toyo-chi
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

> _This is wrong in too many levels..._

BTW, this code is mostly taken from my (initially not intended to publish) Trackma package, so that's my responsibility as well. And excuse me, but where are these .desktop-related functions documented at all?! There is _no single word_ about desktop items in [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/)! (Are they so well hidden, or am I just looking so bad?) I found this `makeDesktopItem` purely coincidentally, looking at random packages. How are these functions even supposed to be discovered?
