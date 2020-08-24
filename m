From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/13]_netsurf:_3.9_=E2=86=92_3.10?=
Date: Mon, 24 Aug 2020 13:27:18 +0000
Message-ID: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update Netsurf to latest public release.
GTK+3 backend is usable in native Wayland. It is the default GTK backend upstream.
I use GTK+3 backend in Wayland occasionally for a few months without any problems.
For this PR I checked also GTK+2 (toolbar icons are missing; I tried updating NETSURF_GTK_RES_PATH as in docs, without any luck) and framebuffer/sixel (as in https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515283366 ) backends.

I'd like to ask @samueldr  and @S-NA who updated netsurf to 3.9 to review these changes.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nixpkgs-review fails:
```
jvzpgfxwj79nka6lb8cids7pgyvb-qtquickcontrols-5.14.2/lib/qt-5.14.2/qml/QtQuick/Controls/Styles/Base/images/needle.png
  mkdir: cannot create directory '/nix/store/w8k3lq0mxlwkjxqvak956p3jfrhhbmx7-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/qml/QtQuick/Controls': Permission denied
  make[2]: *** [Makefile:1642: install_qmlcacheinst] Error 1
  make[2]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src/controls'
  make[1]: *** [Makefile:64: sub-controls-install_subtargets] Error 2
  make[1]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src'
  make: *** [Makefile:61: sub-src-install_subtargets] Error 2
cannot build derivation '/nix/store/7h32a8mlw3y566swsk5m6v4an2pqx22n-qtwayland-5.14.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fgb7yzfif8j363xx95yzj7cl63385mdb-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gr6syv50qvlf9kc43m8fg3zkmyh0nvc2-gmic-qt-gimp-2.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mmc5baix6wf81wmq64b9b73i8f26vil2-gimp-with-plugins-2.10.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ahcvxy0iqhkzpcm0yg2l4lvwxxql9ji-env.drv': 4 dependencies couldn't be built
[0 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/7ahcvxy0iqhkzpcm0yg2l4lvwxxql9ji-env.drv' failed
4 packages failed to build:
gimp-with-plugins gimpPlugins.focusblur gimpPlugins.gmic gimpPlugins.texturize

29 packages built:
gegl_0_4 gimp gimpPlugins.exposureBlend gimpPlugins.fourier gimpPlugins.gap gimpPlugins.gimplensfun gimpPlugins.lightning gimpPlugins.lqrPlugin gimpPlugins.resynthesizer gimpPlugins.ufraw gimpPlugins.waveletSharpen gnome-photos netsurf.browser netsurf.buildsystem netsurf.libcss netsurf.libdom netsurf.libhubbub netsurf.libnsbmp netsurf.libnsfb netsurf.libnsgif netsurf.libnslog netsurf.libnspsl netsurf.libnsutils netsurf.libparserutils netsurf.libsvgtiny netsurf.libutf8proc netsurf.libwapcaplet netsurf.nsgenbind ufraw
```
But it could be because of staging merge, I can't see anything related to netsurf libraries in output. Found these packages as broken in staging:

qtquickcontrols was failing in staging https://hydra.nixos.org/build/125404486 mentioned in #95492
gimpPlugins.gmic was failing in staging https://hydra.nixos.org/build/125459331
gimpPlugins.texturize is broken https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/graphics/gimp/plugins/default.nix#L136
gimpPlugins.focusblur is broken https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/graphics/gimp/plugins/default.nix#L101

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96177
base-commit: 4369b94a828bca05685d67e8250c482b2ca6d865
