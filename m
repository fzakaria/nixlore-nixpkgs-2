From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: gtk3-x11 is built without X11 support
Date: Sat, 31 Jul 2021 23:10:21 +0000
Message-ID: <132259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132259
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gtk3-x11` is built without X11 support on darwin because the Meson build file disables it.

### Steps To Reproduce

The GTK build system was changed to Meson by 638c39e65bce5adcea7b7bebf3586c7ee371563f, and it removed the configure flags that enabled X11 on darwin:

``` diff
-  configureFlags = optional stdenv.isDarwin [
-    "--disable-debug"
-    "--disable-dependency-tracking"
-    "--disable-glibtest"
-  ] ++ optional (stdenv.isDarwin && !x11Support)
-    "--enable-quartz-backend"
-    ++ optional x11Support [
-    "--enable-x11-backend"
-  ] ++ optional waylandSupport [
-    "--enable-wayland-backend"
-  ];
```

But the `meson.build` file of GTK3 disables X11 support on darwin, and [it is harcoded](https://gitlab.gnome.org/GNOME/gtk/-/blob/gtk-3-24/meson.build#L155-160):

``` meson
if os_darwin
  wayland_enabled = false
  x11_enabled = false
else
  quartz_enabled = false
endif 
```

### Expected behavior

`gtk3-x11` should provide X11 support on darwin.

### Additional context

I was trying to fix `pympress` on darwin and I found that `libcanberra-gtk3` is marked as broken (806d814516c14853e7dae37eb9a59c96db557786) because of a missing GKT/X11 header.

It seems that it is the same problem that motivated #82097 to change Vim to use "gtk2" (same missing header `gdk/gdkx.h`).

### Notify maintainers

@hedning @jtojnar @dasj19 @maxeaubrey

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(smancill): `"nixpkgs-21.05pre293250.c8569c32bac, unstable-21.11pre304227.ecaf3da9340"`
 - nixpkgs: `/Users/smancill/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- gtk3-x11
- libcanberra-gtk3
- vim_configurable
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132259
