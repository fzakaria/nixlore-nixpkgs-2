From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphor
Date: Sun, 24 Oct 2021 01:16:52 +0000
Message-ID: <142459.c950241970@nixpkgs.nixlore.dev>
In-Reply-To: <142459@nixpkgs.nixlore.dev>
References: <142459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142459#issuecomment-950241970
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, my issue building this application is getting the correct GTK libraries to make it work. The issue I get is:
```
Traceback (most recent call last):
  File "/nix/store/1vx6ahfiv5l1q2p5p8nls4fgmicm9jnc-gaphor-2.6.5/bin/..gaphor-wrapped-wrapped", line 6, in <module>
    from gaphor.ui import main
  File "/nix/store/1vx6ahfiv5l1q2p5p8nls4fgmicm9jnc-gaphor-2.6.5/lib/python3.9/site-packages/gaphor/__init__.py", line 13, in <module>
    gi.require_version("GtkSource", gtk_source_version)
  File "/nix/store/x0wvq97rkzlcflzhmny0b4y762154jn7-python3.9-pygobject-3.42.0/lib/python3.9/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace GtkSource not available
```
Right now I'm using:
- NativeBuildInputs: gobject-introspection and wrapGAppsHook
- BuildInputs: gtk3 and webkitgtk
- strictDeps = false (avoids asking for PangoCairo)

EDIT: Felt stupid. Was missing gtksourceview4
