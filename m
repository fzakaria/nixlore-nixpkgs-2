From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Mon, 26 Apr 2021 17:09:53 +0000
Message-ID: <120761.c827005126@nixpkgs.nixlore.dev>
In-Reply-To: <120761@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#issuecomment-827005126
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120761` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- exaile

But running it on `unstable` returns:
```
INFO    : Loading Exaile devel...
INFO    : Using Python 3.8.8
INFO    : Using PyGObject 3.38.0
INFO    : Loading settings...
INFO    : Using Locale en_US UTF-8
INFO    : Using Mutagen 1.45.1
INFO    : Using GStreamer 1.18.2
INFO    : Reconfiguring crossfading
INFO    : Crossfade: disabled
INFO    : Using GTK+ 3.24.27
INFO    : Using GTK+ theme oomox-aaa

(exaile:365772): Gtk-WARNING **: 19:09:15.337: Could not find the icon 'starred'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
WARNING : Icon "starred" not found
ERROR   : Unhandled exception
Traceback (most recent call last):
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xl/main.py", line 561, in __init__
    self.__init()
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xl/main.py", line 629, in __init
    from xlgui.widgets.info import Splash
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/widgets/info.py", line 36, in <module>
    from xlgui.widgets import playlist
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/widgets/playlist.py", line 41, in <module>
    from xlgui.widgets.common import AutoScrollTreeView
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/widgets/common.py", line 42, in <module>
    from xlgui import icons
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 760, in <module>
    MANAGER = IconManager()
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 536, in __init__
    self.rating_active_pixbuf = ExtendedPixbuf(
  File "/nix/store/7c1h3xqqpb4frwg7da4w0b1rg6mh8rvw-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 62, in __init__
    pixbuf.get_colorspace(),
AttributeError: 'NoneType' object has no attribute 'get_colorspace'
```
This is inside the nix-review shell.
