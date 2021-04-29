From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 17:31:43 +0000
Message-ID: <120930.rc623254783@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622675393@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622675393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r623254783
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -1,29 +1,57 @@
> [...]
> -, dbus, dbus-glib, ffmpeg, file, fontconfig, freetype
> -, gnome2, gnum4, gtk2, hunspell, libevent, libjpeg
> -, libnotify, libstartup_notification, wrapGAppsHook
> -, libGLU, libGL, perl, python2, libpulseaudio
> -, unzip, xorg, wget, which, yasm, zip, zlib
> -
> -, withGTK3 ? true, gtk3
> +# https://developer.palemoon.org/build/linux/

Hum... The explanation is fine for now. Setting GCC8 in all-packages.nix is a better way to handle this, and the assert would be useful only to block GCC6 and older versions, not the newer ones. After all, the tendency is that they use newer compilers, therefore banning newer compilers makes little sense.
