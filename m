From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot start plasmashell
Date: Sun, 16 Apr 2023 14:37:42 +0000
Message-ID: <226480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226480
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot start plasmashell

### Steps To Reproduce
Steps to reproduce the behavior:
1. plasmashell --replace

### Expected behavior
plasmashell starts

### Logs
```
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, xcb.

zsh: IOT instruction (core dumped)  plasmashell --replace
```
### Logs with QT_DEBUG_PLUGINS=1
```
Cannot load library /nix/store/b7p2kyi3qn281x9b9bz4qjhan53vgmj4-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins/platforms/libqxcb.so: (/nix/store/8bmp6r3a0xfha3wj36phlc47clh9w81l-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/jj9ffqy88cffrywn1kgpxkgkkzs5rj4m-libICE-1.0.10/lib/libICE.so.6))
QLibraryPrivate::loadPlugin failed on "/nix/store/b7p2kyi3qn281x9b9bz4qjhan53vgmj4-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/b7p2kyi3qn281x9b9bz4qjhan53vgmj4-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins/platforms/libqxcb.so: (/nix/store/8bmp6r3a0xfha3wj36phlc47clh9w81l-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/jj9ffqy88cffrywn1kgpxkgkkzs5rj4m-libICE-1.0.10/lib/libICE.so.6))"
```
### Notify maintainers

@ttuegel @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05pre474054.85b081528b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226480
