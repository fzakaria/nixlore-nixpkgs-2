From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sun, 18 Dec 2022 07:18:00 +0000
Message-ID: <206580.rc1051544318@nixpkgs.nixlore.dev>
In-Reply-To: <206580.rc1051442110@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.rc1051442110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051544318
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      qmake
>      removeReferencesTo
> -    wrapQtAppsHook

Overriding `XDG_DATA_DIRS` before starting calibre still results in a working program (just with a warning about missing icon) :
```
> result/bin/calibre

(python:111418): Gtk-WARNING **: 07:49:04.768: Could not find the icon 'user-home-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
```
Your question prompted me to question, whether we need the `wrapQtAppsHook` at all. Turns out, we don't. Calibre compiles and runs just fine without `wrapQtAppsHook`.
