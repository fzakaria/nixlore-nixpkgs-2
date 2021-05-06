From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solaar: TypeError: Argument 1 does not allow None as a value
Date: Thu, 06 May 2021 07:28:54 +0000
Message-ID: <118622.c833297640@nixpkgs.nixlore.dev>
In-Reply-To: <118622@nixpkgs.nixlore.dev>
References: <118622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118622#issuecomment-833297640
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error, here's the output i get when running `solaar --window=show`
```
(.solaar-wrapped:56467): Gtk-WARNING **: 12:56:34.032: Could not find the icon 'solaar-init-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(.solaar-wrapped:56467): Gtk-WARNING **: 12:56:34.041: Found an icon but could not load it. Most likely gdk-pixbuf does not provide SVG support.
Traceback (most recent call last):
  File "/nix/store/mwjwlr3bdqcbggxmqqgnp7x25sqqznjm-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 143, in <lambda>
    application.connect('startup', lambda app, startup_hook:_startup(app,startup_hook,use_tray,show_window), startup_hook)
  File "/nix/store/mwjwlr3bdqcbggxmqqgnp7x25sqqznjm-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 101, in _startup
    window.init(show_window, use_tray)
  File "/nix/store/mwjwlr3bdqcbggxmqqgnp7x25sqqznjm-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/window.py", line 744, in init
    Gtk.Window.set_default_icon_from_file(_icons.icon_file(NAME.lower()))
TypeError: Argument 0 does not allow None as a value
Traceback (most recent call last):
  File "/nix/store/mwjwlr3bdqcbggxmqqgnp7x25sqqznjm-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 112, in _activate
    app.add_window(window._window)
TypeError: Argument 1 does not allow None as a value
```
I'm running i3 as my desktop environment
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.32, NixOS, 21.05pre287001.39e6bf76474 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre287001.39e6bf76474"`
 - channels(aszen): `"nixos-21.05pre283256.b2f2d04f01b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
