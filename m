From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gajim broken since 21.05
Date: Wed, 04 Aug 2021 08:18:11 +0000
Message-ID: <132632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132632
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gajim does not start since the librsvg-2.50.5 is linked against glibc-2.32 while the python runtime is linked against glibc-2.31

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA gajim
2. gajim

### Expected behavior
gajim works

### Screenshots
```
...
08/04/21 10:05:35 (W) gajim.c.logger             Execution time for _get_jid_ids_from_db: 168 ms
08/04/21 10:05:35 (W) gajim.c.logger             Execution time for _load_caps_data: 90 ms

(org.gajim.Gajim:106721): Gtk-WARNING **: 10:05:36.373: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/breeze-dark/status/16/image-missing.svg: Unable to load image-loading module: /nix/store/hwk5wmw2hi2v6k6kkgwiychncbig16bp-librsvg-2.50.5/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/hwk5wmw2hi2v6k6kkgwiychncbig16bp-librsvg-2.50.5/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/breeze-dark/status/16/image-missing.svg: Unable to load image-loading module: /nix/store/hwk5wmw2hi2v6k6kkgwiychncbig16bp-librsvg-2.50.5/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/hwk5wmw2hi2v6k6kkgwiychncbig16bp-librsvg-2.50.5/lib/librsvg-2.so.2) (gdk-pixbuf-error-quark, 5)
fish: Job 1, 'gajim' terminated by signal SIGABRT (Abort)
```
### Notify maintainers

@raskin
@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2001.d4590d21006 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2001.d4590d21006"`
 - channels(poelzi): `"home-manager-21.05, nixos-21.05.2001.d4590d21006"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132632
