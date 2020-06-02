From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.10
Date: Tue, 02 Jun 2020 14:34:52 +0000
Message-ID: <89352.c637583262@nixpkgs.nixlore.dev>
In-Reply-To: <89352@nixpkgs.nixlore.dev>
References: <89352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89352#issuecomment-637583262
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the following issue on Ubuntu 18.04 (x86-64) using ``nix-review pr 89352``, but had similar issues with GUI apps before. Would appreciate an independent tester on NixOS @mimame 

```bash
$ nix-shell /home/.../.cache/nixpkgs-review/pr-89352/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-89352]$ klavaro

(process:8519): Gtk-WARNING **: 10:18:52.985: Locale not supported by C library.
        Using the fallback 'C' locale.
Gtk-Message: 10:18:53.009: Failed to load module "canberra-gtk-module"
Gtk-Message: 10:18:53.010: Failed to load module "canberra-gtk-module"

(klavaro:8519): Gtk-WARNING **: 10:18:53.295: Could not load image 'other.png': Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory

(klavaro:8519): Gtk-WARNING **: 10:18:53.345: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.

(klavaro:8519): Gtk-WARNING **: 10:18:53.364: Could not load image 'key.png': Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory

(klavaro:8519): Gtk-WARNING **: 10:18:53.365: Could not load image 'altcolor.png': Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory

(klavaro:8519): Gtk-WARNING **: 10:18:53.366: Could not load image 'progress.png': Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory

(klavaro:8519): Gtk-WARNING **: 10:18:53.366: Could not load image 'top10.png': Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/gnome/16x16/status/image-missing.png: Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/gnome/16x16/status/image-missing.png: Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory (gdk-pixbuf-error-quark, 5)
Aborted (core dumped)
```
