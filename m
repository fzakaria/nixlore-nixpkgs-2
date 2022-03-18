From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Fri, 18 Mar 2022 18:20:34 +0000
Message-ID: <155044.c1072675304@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1072675304
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround I'm adding the font path with `xset` at the beginning of my user session in GDM with `.config/autostart/x-ghostscript-fonts.desktop` with content
```
[Desktop Entry]
Name=X11 Gnostscript Fonts
GenericName=X11 Gnostscript Fonts
Comment=XWayland doesn't honor xorg.conf
Exec=/bin/sh -c "xset fp+ /run/current-system/sw/share/ghostscript/fonts/;xset fp rehash"
Terminal=false
StartupNotify=true
Type=Application
Categories=X11;Legacy;Startup
```
as suggested in https://lzone.de/blog/The-silent-death-of-.xprofile-in-GNOME-3.22.

I'm not closing the issue as IMHO, with the introduction of `Wayland`, the `xserver` infrastructure needs some re-work (unless I'm missing something).
