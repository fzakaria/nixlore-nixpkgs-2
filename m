From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fractal crashes on GNOME 40
Date: Sat, 08 May 2021 02:41:02 +0000
Message-ID: <122146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122146
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I updated to nixos-unstable at a revision pushed to master branch today, so as to get GNOME 40, and then installed [Fractal](https://wiki.gnome.org/Apps/Fractal) which fails to launch,

```
❯ RUST_BACKTRACE=1 fractal 
/nix/store/gc3d980x8npagswg2indyv2k4n390n4z-glib-networking-2.68.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_tls_channel_binding_error_quark
Failed to load module: /nix/store/gc3d980x8npagswg2indyv2k4n390n4z-glib-networking-2.68.1/lib/gio/modules/libgiognutls.so

(fractal:83029): Gtk-WARNING **: 22:37:14.613: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/a66zzi1h8qskysf7gil7mc1didy7a1gn-adwaita-icon-theme-40.1.1/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /nix/store/a66zzi1h8qskysf7gil7mc1didy7a1gn-adwaita-icon-theme-40.1.1/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)
Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Using [this nix config](https://github.com/srid/nixos-config/commit/700724433e58f77e9e84921a6c8f3b05fac21c75)
1. `nix-shell -p fractal --run fractal`


**Notify maintainers**

@dtzWill @worldofpeace 

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 21.05.20210507.9468b07 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122146
