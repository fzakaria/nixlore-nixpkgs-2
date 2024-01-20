From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Sat, 20 Jan 2024 17:22:54 +0000
Message-ID: <252613.rc1460560320@nixpkgs.nixlore.dev>
In-Reply-To: <252613.rc1312206126@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.rc1312206126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1460560320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -42,15 +42,15 @@ buildPythonPackage rec {
> [...]
>      glib
>    ] ++ lib.optionals stdenv.isDarwin [
>      ncurses
>    ];
>  
>    propagatedBuildInputs = [
>      pycairo
> -    cairo

Looking at the outputs some more, I think removal of cairo from propagation is correct:

```ShellSession
$ rg -i cairo result-dev/

$ rg -i cairo result/
result/lib/python3.11/site-packages/pygtkcompat/pygtkcompat.py
172:    # pangocairo
173:    gi.require_version('PangoCairo', '1.0')
174:    from gi.repository import PangoCairo
####    ⬆️⬆️⬆️⬆️⬆️ This is part of Pango
175:    _patch_module('pangocairo', PangoCairo)

result/lib/python3.11/site-packages/gi/overrides/Gdk.py
161:        from gi.repository import cairo as _cairo
####    ⬆️⬆️⬆️⬆️⬆️ This is part of gobject-introspection or maybe _gi_cairo.cpython-311-x86_64-linux-gnu.so
162:        Rectangle = _cairo.RectangleInt
176:        def cairo_create(self):
177:            return Gdk.cairo_create(self)
191:        def cairo_create(self):
192:            return Gdk.cairo_create(self)

result/lib/python3.11/site-packages/gi/__init__.py
160:        Introspection namespace of the foreign module (e.g. "cairo")
171:        import cairo
172:        gi.require_foreign('cairo')
####    ⬆️⬆️⬆️⬆️⬆️ This is just docs
```

It should still remain in `buildInputs` to be able to build `_gi_cairo.cpython-311-x86_64-linux-gnu.so`.
