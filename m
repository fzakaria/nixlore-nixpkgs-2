From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autokey does not work on KDE
Date: Sat, 11 Sep 2021 18:10:50 +0000
Message-ID: <137417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137417
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running autokey it does not work (it errors).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `autokey` package from nixpkgs.
2. Run `autokey-gtk -c` in the terminal.

### Expected behavior
The program should work.

### Additional context
This is the error message:
```
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 21, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 22, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 23, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 24, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 25, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 26, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 27, major_opcode = 33, minor_opcode = 0
X protocol error:
<class 'Xlib.error.BadAccess'>: code = 10, resource_id = 1735, sequence_number = 28, major_opcode = 33, minor_opcode = 0

(.autokey-gtk-wrapped:116201): Gtk-WARNING **: 20:06:05.443: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(.autokey-gtk-wrapped:116201): Gtk-WARNING **: 20:06:05.443: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(.autokey-gtk-wrapped:116201): Gtk-WARNING **: 20:06:05.443: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version

(.autokey-gtk-wrapped:116201): GLib-GIO-ERROR **: 20:06:05.533: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
After searching through the autokey repo, I believe the X protocol errors can be safely ignored. The important part is the final error (about GSettings schemas).

Autokey was last updated 2 years ago, it's quite out of date. I haven't tested if the latest version fixes this problem or not.

Also, it seems that the `autokey-qt` program is missing, only `autokey-gtk` / `autokey-run` / `autokey-shell` are installed.

### Notify maintainers

@pneumaticat (doesn't seem to exist anymore)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre313614.09cd65b33c5, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- autokey
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137417
