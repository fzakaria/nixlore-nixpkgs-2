From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exaile: add python3 to PATH
Date: Wed, 04 May 2022 18:55:25 +0000
Message-ID: <169494.c1117693120@nixpkgs.nixlore.dev>
In-Reply-To: <169494@nixpkgs.nixlore.dev>
References: <169494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169494#issuecomment-1117693120
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169494` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- exaile
```
/results/exaile/bin/exaile 
INFO    : Loading Exaile devel...
INFO    : Using Python 3.9.12
INFO    : Using PyGObject 3.42.0
INFO    : Loading settings...
INFO    : Using Locale en_US UTF-8
INFO    : Using Mutagen 1.45.1
INFO    : Using GStreamer 1.20.1
INFO    : Reconfiguring crossfading
INFO    : Crossfade: disabled
INFO    : Using GTK+ 3.24.33
INFO    : Using GTK+ theme Adwaita
WARNING : Icon "starred" not found
ERROR   : Unhandled exception
Traceback (most recent call last):
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xl/main.py", line 561, in __init__
    self.__init()
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xl/main.py", line 629, in __init
    from xlgui.widgets.info import Splash
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/widgets/info.py", line 36, in <module>
    from xlgui.widgets import playlist
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/widgets/playlist.py", line 41, in <module>
    from xlgui.widgets.common import AutoScrollTreeView
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/widgets/common.py", line 42, in <module>
    from xlgui import icons
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 760, in <module>
    MANAGER = IconManager()
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 536, in __init__
    self.rating_active_pixbuf = ExtendedPixbuf(
  File "/nix/store/87vyfan5qchph46zyp3i629zxmg293gq-exaile-4.1.1/lib/exaile/xlgui/icons.py", line 62, in __init__
    pixbuf.get_colorspace(),
AttributeError: 'NoneType' object has no attribute 'get_colorspace'
```
Also this:
```
[nix-shell:~/.cache/nixpkgs-review/pr-169494]$ ls -lah results/exaile/bin/
total 44K
dr-xr-xr-x 2 root root 4.0K Jan  1  1970 .
dr-xr-xr-x 6 root root 4.0K Jan  1  1970 ..
-r-xr-xr-x 1 root root  12K Jan  1  1970 exaile
-r-xr-xr-x 1 root root  12K Jan  1  1970 .exaile-wrapped
-r-xr-xr-x 1 root root 6.1K Jan  1  1970 .exaile-wrapped_
-r-xr-xr-x 1 root root  620 Jan  1  1970 ..exaile-wrapped-wrapped
```
not sure if that was intended...
