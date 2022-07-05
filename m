From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 03:54:22 +0000
Message-ID: <180191.c1174576700@nixpkgs.nixlore.dev>
In-Reply-To: <180191@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#issuecomment-1174576700
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully. Tried to run the `solaar` app, but:
```
[nix-shell:~/.cache/nixpkgs-review/pr-180191-1]$ results/solaar/bin/solaar
Gtk-Message: 13:53:29.751: Failed to load module "colorreload-gtk-module"

(.solaar-wrapped:12367): Gtk-WARNING **: 13:53:29.766: Found an icon but could not load it. Most likely gdk-pixbuf does not provide SVG support.
Traceback (most recent call last):
  File "/nix/store/ql2b37hi8hhkgz84dvzr4gmpfh8ika5p-solaar-1.1.4/lib/python3.10/site-packages/solaar/ui/__init__.py", line 169, in <lambda>
    application.connect('startup', lambda app, startup_hook: _startup(app, startup_hook, use_tray, show_window), startup_hook)
  File "/nix/store/ql2b37hi8hhkgz84dvzr4gmpfh8ika5p-solaar-1.1.4/lib/python3.10/site-packages/solaar/ui/__init__.py", line 116, in _startup
    window.init(show_window, use_tray)
  File "/nix/store/ql2b37hi8hhkgz84dvzr4gmpfh8ika5p-solaar-1.1.4/lib/python3.10/site-packages/solaar/ui/window.py", line 829, in init
    Gtk.Window.set_default_icon_from_file(_icons.icon_file(NAME.lower()))
TypeError: Argument 0 does not allow None as a value
Traceback (most recent call last):
  File "/nix/store/ql2b37hi8hhkgz84dvzr4gmpfh8ika5p-solaar-1.1.4/lib/python3.10/site-packages/solaar/ui/__init__.py", line 134, in _command_line
    _activate(app)
  File "/nix/store/ql2b37hi8hhkgz84dvzr4gmpfh8ika5p-solaar-1.1.4/lib/python3.10/site-packages/solaar/ui/__init__.py", line 127, in _activate
    app.add_window(window._window)
TypeError: Argument 1 does not allow None as a value
```
related to the removal of `gdk-pixbuf` and `librsvg`?
