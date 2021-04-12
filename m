From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mutter fails to build
Date: Mon, 12 Apr 2021 03:15:50 +0000
Message-ID: <119202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119202
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
The Meson build system
Version: 0.57.1
Source dir: /build/mutter-3.38.3
Build dir: /build/mutter-3.38.3/build
Build type: native build
Project name: mutter
Project version: 3.38.3
C compiler for the host machine: gcc (gcc 10.2.0 "gcc (GCC) 10.2.0")
C linker for the host machine: gcc ld.bfd 2.35.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Library m found: YES
Found pkg-config: /nix/store/sliky5h3af5w5bp0lvasrs5cxsks82sy-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency x11 found: YES 1.7.0
Run-time dependency graphene-gobject-1.0 found: YES 1.10.2
Run-time dependency gtk+-3.0 found: YES 3.24.27
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.2
Run-time dependency pango found: YES 1.48.3
Run-time dependency cairo found: YES 1.16.0
Run-time dependency cairo-gobject found: YES 1.16.0
Run-time dependency pangocairo found: YES 1.48.3
Run-time dependency fribidi found: YES 1.0.10
Run-time dependency gsettings-desktop-schemas found: YES 3.38.0
Run-time dependency glib-2.0 found: YES 2.66.8
Run-time dependency gio-unix-2.0 found: YES 2.66.8
Dependency gio-unix-2.0 found: YES 2.66.8 (cached)
Run-time dependency gobject-2.0 found: YES 2.66.8
Dependency gobject-2.0 found: YES 2.66.8 (cached)
Run-time dependency gmodule-no-export-2.0 found: YES 2.66.8
Run-time dependency gnome-settings-daemon found: YES 3.38.1
Run-time dependency json-glib-1.0 found: YES 1.6.2
Run-time dependency gnome-desktop-3.0 found: YES 3.38.4
Run-time dependency xcomposite found: YES 0.4.5
Run-time dependency xcursor found: YES 1.2.0
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency xdamage found: NO (tried pkgconfig)

meson.build:115:0: ERROR: Dependency "xdamage" not found, tried pkgconfig

A full log can be found at /build/mutter-3.38.3/build/meson-logs/meson-log.txt
builder for '/nix/store/8cd8zaxr10pjwnfpc3snr766315vgds7-mutter-3.38.3.drv' failed with exit code 1
error: build of '/nix/store/8cd8zaxr10pjwnfpc3snr766315vgds7-mutter-3.38.3.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
`[davidak@gaming:~/code/nixpkgs]$ nix-build . -A gnome3.mutter`

**Expected behavior**
no build fail

**Additional context**
from staging branch at 8c3fc3abfbed6f4975f4d5318035f606a153b042

not reproducible on master

**Notify maintainers**
@NixOS/gnome 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre281538.9e377a6ce42, nixos-hardware, nixos-unstable-21.05pre281538.9e377a6ce42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119202
