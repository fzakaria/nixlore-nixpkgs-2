From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin wrong ELF class
Date: Thu, 08 Apr 2021 15:51:24 +0000
Message-ID: <118824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118824
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Despite I install x86 application, it try to use x64 and crash on x64 NixOs.

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-shell shell.nix`
2. `nix-shell $ firefox`. There are many warnings like that, but aplication still running. I copy only cople first lines.
```/nix/store/1nym2w2r87gp87ag7g245ahrjnymg2nz-glib-networking-2.64.3/lib/gio/modules/libgiognomeproxy.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/1nym2w2r87gp87ag7g245ahrjnymg2nz-glib-networking-2.64.3/lib/gio/modules/libgiognomeproxy.so
/nix/store/1nym2w2r87gp87ag7g245ahrjnymg2nz-glib-networking-2.64.3/lib/gio/modules/libgiognutls.so: wrong ELF class: ELFCLASS64
```
3. Press Ctrl + O or Ctrl + S. After that it crush with this error
```(crashreporter:14425): Gtk-WARNING **: 18:04:30.056: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png: Не удалось загрузить модуль загрузки изображений: /nix/store/26qasd617ydbms711kqp7mm1f699j55m-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /nix/store/26qasd617ydbms711kqp7mm1f699j55m-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: wrong ELF class: ELFCLASS64 (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png: Не удалось загрузить модуль загрузки изображений: /nix/store/26qasd617ydbms711kqp7mm1f699j55m-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /nix/store/26qasd617ydbms711kqp7mm1f699j55m-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: wrong ELF class: ELFCLASS64 (gdk-pixbuf-error-quark, 5)
```
**Expected behavior**
Use correct library's version.

**Additional context**
```$ cat shell.nix 
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    nativeBuildInputs = [ pkgs.pkgsi686Linux.firefox-bin ];
  }
```
**Notify maintainers**
@taku0

**Metadata**
```$ $  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.24, NixOS, 20.09.3732.91b77fe6942 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3732.91b77fe6942, nixos-unstable-21.03pre261422.1a57d96edd1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
- pkgsi686Linux.firefox-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118824
