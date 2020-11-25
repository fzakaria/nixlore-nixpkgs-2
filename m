From: "ralsei" <ralsei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PCSX2 GUI functions poorly on Sway
Date: Wed, 25 Nov 2020 03:15:18 +0000
Message-ID: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850
X-GitHub-Login: ralsei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running PCSX2 on Sway/Wayland under XWayland, the GUI performs terribly laggy and freezes consistently. Additionally, my GTK theme does not behave as expected; highlights, etc do not appear properly. After a relatively small amount of time interacting with the menus, I have to `pkill PCSX2` to escape.

This likely has to do something with the following series of errors when running `PCSX2 --help`, leading me to believe this is a nixpkgs issue rather than one with PCSX2 or Sway. It could be an issue with GTK+ under XWayland, in which case this report should be closed.

```
(PCSX2:5357): Gtk-WARNING **: 22:09:00.757: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libadwaita.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.758: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libadwaita.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.761: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.761: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.761: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.762: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.762: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.763: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.763: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.763: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.763: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.764: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64

(PCSX2:5357): Gtk-WARNING **: 22:09:00.764: /etc/profiles/per-user/hazel/lib/gtk-2.0/2.10.0/engines/libmurrine.so: wrong ELF class: ELFCLASS64
```

**To Reproduce**
Steps to reproduce the behavior:
1. Use Sway
2. `nix-shell -p pcsx2 --run PCSX2`
3. Observe bad

**Expected behavior**
For the GUI to not lag and for me to be able to load a game.

**Screenshots**
![image](https://user-images.githubusercontent.com/16062051/100178700-76f0bc00-2ea2-11eb-8fc0-8194e2391870.png)

Note the `GDK_IS_PIXBUF` failures in the logs.

**Notify maintainers**
@hrdinka @samuelgrf @GovanifY 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager-20.09, nixos-20.09.2016.19db3e5ea27, nixos-hardware, nixos-unstable-21.03pre253014.6625284c397"`
 - channels(hazel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104850
