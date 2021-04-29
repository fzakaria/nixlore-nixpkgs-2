From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 06:04:55 +0000
Message-ID: <120930.rc622756004@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622675393@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622675393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r622756004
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

It's from the stdenv override in all-packages.nix that I had to remove to fix WebGL on my machine, I moved it here because I didn't want to lose the link completely. The compiler guideline there is still relevant for the official branding we use.

> GCC versions 4.9, 5.x, 7.x, 8.x, 9.x or 10.x
> 
>   - GCC 6.x is not _at all_ recommended and has been known to produce unstable binaries. It has been reported that Debian-based GCC 6.x seems to produce stable enough binaries. Your mileage will vary, of course.
>   - GCC 9.x and 10.x are still considered experimental at this time, however, they have thus far produced stable binaries.

I can add more context to the comment if you want. I had also planned to `assert` if a supported stdenv is used so a future GCC bump in stdenv wouldn't pull palemoon into an unsupported setup. Or does that seem too "overkill" to you?
