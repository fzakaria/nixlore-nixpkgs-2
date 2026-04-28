From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld: Crash when closing inner tab
Date: Tue, 28 Apr 2026 05:11:15 +0000
Message-ID: <89707.c4332510063@nixpkgs.nixlore.dev>
In-Reply-To: <89707@nixpkgs.nixlore.dev>
References: <89707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89707#issuecomment-4332510063
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've migrated to sway recently and observe the same crash:

```
Gtk:ERROR:../gtk/gtkwidget.c:5590:gtk_widget_unrealize: assertion failed: (!widget->priv->mapped)
Bail out! Gtk:ERROR:../gtk/gtkwidget.c:5590:gtk_widget_unrealize: assertion failed: (!widget->priv->mapped)
```

The first "gtk" error in the long list of error is:

```
Traceback (most recent call last):
  File "/nix/store/iv8sxkjmyah7xppi2nnk03v7mkq77kz1-meld-3.23.1/lib/python3.13/site-packages/meld/diffgrid.py", line 35, in do_realize
    self._handle1.realize(self)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/iv8sxkjmyah7xppi2nnk03v7mkq77kz1-meld-3.23.1/lib/python3.13/site-packages/meld/diffgrid.py", line 281, in realize
    attr.cursor = Gdk.Cursor.new_from_name(
                  ~~~~~~~~~~~~~~~~~~~~~~~~^
        widget.get_display(),
        ^^^^^^^^^^^^^^^^^^^^^
        "col-resize",
        ^^^^^^^^^^^^^
    )
    ^
TypeError: constructor returned NULL
```

Running meld with `GDK_BACKEND=x11` fix the problem.

using nixos-unstable.

*edit*:

Problem solved by changing my cursors. I removed this from my home-manager logic:

```diff
   gtk = {
     enable = true;
-
-    cursorTheme.package = pkgs.xcursor-themes;
-    cursorTheme.name = "whiteglass";
-    cursorTheme.size = 16;
   };
```
