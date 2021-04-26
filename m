From: "tenaf0" <tenaf0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Mon, 26 Apr 2021 10:32:06 +0000
Message-ID: <117081.c826720590@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-826720590
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an occasional error with programs that try to open the gtk file chooser dialog. It happens with programs built on non-gnome-40 branch like firefox, chromium and krita and it is fixed by building it on gnome-40. So it's not a show-stopper, just wanted to mention it here.

Here is the error message in case of krita:
```
(.krita-wrapped:19377): Gtk-WARNING **: 12:19:55.482: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/c20nvqh5cbzwbi5jcmz8agd6xw7glsji-adwaita-icon-theme-40.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/c20nvqh5cbzwbi5jcmz8agd6xw7glsji-adwaita-icon-theme-40.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Aborted (core dumped)
```

And in case of chromium:
```
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/24xvj3dmqpxv1ypa7wsj7iy937s6x5xh-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/24xvj3dmqpxv1ypa7wsj7iy937s6x5xh-adwaita-icon-theme-3.38.0/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Aborted (core dumped)
```
