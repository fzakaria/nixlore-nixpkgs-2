From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-bin fails to start
Date: Wed, 03 May 2023 14:02:05 +0000
Message-ID: <229678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229678
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to execute the `anki` binary from the `anki-bin` derivation gives the following error message:

```
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: In /nix/store/9f6fq0l2k6ybd4k3h482ahwkwgkyrw02-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-generic.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/9f6fq0l2k6ybd4k3h482ahwkwgkyrw02-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-egl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/9f6fq0l2k6ybd4k3h482ahwkwgkyrw02-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-xcomposite-egl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/9f6fq0l2k6ybd4k3h482ahwkwgkyrw02-qtwayland-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqwayland-xcomposite-glx.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqvnc.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqminimal.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqlinuxfb.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqoffscreen.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqeglfs.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt warning: In /nix/store/q4cwmrcqrw27irv8qw82ai662hfv7635-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqminimalegl.so:
  Plugin uses incompatible Qt library (5.15.0) [release] 
Qt info: Could not load the Qt platform plugin "xcb" in "" even though it was found. 
Qt fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: vkkhrdisplay, vnc, minimal, xcb, linuxfb, wayland, wayland-egl, offscreen, eglfs, minimalegl.
```

Setting DISABLE_QT5_COMPAT=1 yields the same error message, without the first couple of lines about Qt5.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nixos-unstable, or nixpkgs-master
2. `nix run nixpkgs#anki-bin`

### Expected behavior
Anki would start normally

### Additional context
I'm currently running nixos-unstable, and using KDE as my desktop environment.

### Notify maintainers
@mahmoudk1000 @Atemu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/ycwxxfi2yv4nd8y66bxdc8pww9mhjwgj-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229678
