From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 21:24:29 +0000
Message-ID: <120930.rc623412749@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622675393@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622675393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r623412749
X-GitHub-Login: OPNA2608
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

> Setting GCC8 in all-packages.nix is a better way to handle this

I agree, but that is what broke GL loading for me in the first place so I consider that not-viable.

> and the assert would be useful only to block GCC6 and older versions, not the newer ones. After all, the tendency is that they use newer compilers, therefore banning newer compilers makes little sense.

Their tendency is actually to build releases on a CentOS 7 system with GCC 7.x (or maybe 8.x in the future) until June 30th 2024, [last thing I remember](https://forum.palemoon.org/viewtopic.php?f=37&t=23031&start=20#p175838). I do see your point though.
