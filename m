From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Wed, 07 Oct 2020 13:53:23 +0000
Message-ID: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In https://github.com/NixOS/nixpkgs/commit/3cbcc14eef897607c50be4a9918d88614ea9881e the Qt version used in Python packages was pinned to 5.14. This was done because certain *applications* were not compatible. In principle, we should try to have the same Qt version in the Python packages set as in the top-level set, and override applications in case they're not compatible.

There were some problems with how the pinning to 5.14 was done, which eventually led to https://github.com/NixOS/nixpkgs/pull/98197.

This PR now unpins the Qt version. Applications are going to need some fixing, as is done for Qutebrowser in https://github.com/NixOS/nixpkgs/pull/98197.

This fixes https://github.com/NixOS/nixpkgs/issues/99937 + fixes https://github.com/NixOS/nixpkgs/issues/99982 + fixes #99951 .

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Packages

Just to note anyone wishing to help, these are the affected packages, filtered from ofborg's eval:

- [x] aj-snapshot
- [x] anki
- [x] ankisyncd
- [x] appleseed
- [x] asymptote
- [x] audiality2
- [x] backintime
- [x] backintime-qt4
- [x] cadence
- [x] calibre
- [x] calibre-py2 - build and run with `libsForQt5.callPackage` (instead of `libsForQt514.callPackage`) - not sure if this needs to be committed, considering https://github.com/NixOS/nixpkgs/commit/22167ae45fb27fac1e6aec7d1bf6ce82516fcb12 .
- [x] calibre-py3 - build and run with `libsForQt5.callPackage` (instead of `libsForQt514.callPackage`) - not sure if this needs to be committed, considering https://github.com/NixOS/nixpkgs/commit/22167ae45fb27fac1e6aec7d1bf6ce82516fcb12 .
- [x] carla
- [x] cq-editor
- [x] cura - The gui seems to work, though it segfaulted when I quit the program, and the console showed lots of deprecation warning. If qt5.14 will be desired for it, it will need a big diff for an override.
- [x] curaengine
- [x] curaLulzbot - same as cura
- [ ] dupeguru - fails to build from before this change ([example](https://hydra.nixos.org/build/127857616)).
- [x] electron-cash
- [x] electrum
- [x] electrum-ltc
- [x] faust2jack - only affected by sip patch, should be find if it builds.
- [x] faust2jaqt - only affected by sip patch, should be find if it builds.
- [x] fdroidserver
- [x] ffado - only affected by sip patch, should be find if it builds.
- [x] flatcam
- [x] flent
- [x] freecad
- [x] freecadStable
- [x] frescobaldi
- [x] friture - runs fine sort of, no qt related errors but does print opengl related errors.
- [x] giada
- [x] gitAndTools.git-annex-metadata-gui
- [x] gitAndTools.git-cola
- [x] git-cola
- [x] gmic-qt-krita
- [ ] gns3-gui - should be OK, as it's only pyqt5 that was upgraded for it.
- [x] gnss-sdr - should be tested with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gnuradio - should be tested with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gnuradio-with-packages - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gqrx - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-ais - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-gsm - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-limesdr - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-nacl - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-osmosdr - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] gr-rds - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [x] hplip
- [ ] hplip_3_16_11
- [ ] hplip_3_18_5
- [x] hplipWithPlugin
- [ ] hplipWithPlugin_3_16_11
- [ ] hplipWithPlugin_3_18_5
- [ ] ihaskell
- [x] inkcut
- [x] inspectrum - should be unaffected with https://github.com/NixOS/nixpkgs/pull/99685
- [ ] jack1
- [ ] jack2
- [ ] jack2Full
- [ ] jackmix_jack1
- [x] kcc
- [x] kmymoney
- [ ] koboredux
- [ ] koboredux-free
- [x] krita
- [x] krop
- [ ] labelImg - - should be OK, as it's only pyqt5 that was upgraded for it.
- [x] leo-editor
- [x] libffado
- [x] littlegptracker
- [x] lsp-plugins
- [x] ltc-tools
- [x] luppp
- [x] maestral-gui (https://github.com/NixOS/nixpkgs/pull/99589)
- [x] manuskript
- [ ] mnemosyne
- [ ] mooSpace
- [ ] multibootusb
- [ ] nagstamon
- [x] onionshare
- [x] onionshare-gui
- [x] openshot-qt
- [x] persepolis
- [X] picard - should be OK
- [ ] plover.dev
- [x] puddletag (`qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
`)
- [x] pulseeffects
- [x] python27Packages.androguard
- [ ] python27Packages.appleseed
- [ ] python27Packages.binwalk-full
- [ ] python27Packages.jupyter
- [ ] python27Packages.pivy
- [ ] python27Packages.poppler-qt5
- [ ] python27Packages.pykdl
- [ ] python27Packages.pyqt4
- [x] python27Packages.pyqt5
- [x] python27Packages.pyqt5_with_qtmultimedia
- [ ] python27Packages.pyqt5_with_qtwebkit
- [ ] python27Packages.pyqtgraph
- [ ] python27Packages.pyqtwebengine
- [ ] python27Packages.pyside2
- [ ] python27Packages.pyside2-tools
- [ ] python27Packages.qscintilla
- [x] python27Packages.qscintilla-qt4
- [ ] python27Packages.qscintilla-qt5
- [ ] python27Packages.qtconsole
- [ ] python27Packages.shiboken2
- [x] python27Packages.sip
- [ ] python27Packages.subdownloader
- [x] python3Packages.androguard
- [ ] python3Packages.ansible-kernel
- [ ] python3Packages.binwalk-full
- [ ] python3Packages.enaml
- [ ] python3Packages.enamlx
- [ ] python3Packages.jupyter
- [ ] python3Packages.libarcus
- [ ] python3Packages.libsavitar
- [ ] python3Packages.lightparam
- [ ] python3Packages.mayavi
- [ ] python3Packages.pivy
- [ ] python3Packages.poppler-qt5
- [ ] python3Packages.pykdl
- [x] python3Packages.pyqt4
- [x] python3Packages.pyqt5
- [x] python3Packages.pyqt5_with_qtmultimedia
- [x] python3Packages.pyqt5_with_qtwebkit
- [ ] python3Packages.pyqtgraph
- [ ] python3Packages.pyqtwebengine
- [ ] python3Packages.pyside2
- [ ] python3Packages.pyside2-tools
- [ ] python3Packages.qimage2ndarray
- [ ] python3Packages.qreactor
- [ ] python3Packages.qscintilla-qt5
- [ ] python3Packages.qtconsole
- [ ] python3Packages.quamash
- [ ] python3Packages.roboschool
- [ ] python3Packages.shiboken2
- [x] python3Packages.sip
- [ ] python3Packages.skein
- [x] python3Packages.spyder
- [ ] python3Packages.spyder_3 (`qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.`, old version, probably best removed)
- [ ] python3Packages.stytra
- [ ] python3Packages.trezor_agent
- [ ] python3Packages.uranium
- [ ] python3Packages.vega
- [x] python3Packages.weboob - builds, but I couldn't find a single binary that should launch a gui there.
- [x] qarte
- [x] qgis (`error: no matching function for call to ‘QsciAPIs::QsciAPIs()’`)
- [x] qgis-unwrapped
- [x] qnotero
- [x] qpaeq
- [x] qradiolink - should be unaffected / tested along with https://github.com/NixOS/nixpkgs/pull/99685
- [x] qutebrowser - Should work, given that qt is not updated for it ([commit](https://github.com/NixOS/nixpkgs/pull/99956/commits/2667af4062ef0710b486fbae3108e0141aecb0fc)).
- [x] rapid-photo-downloader
- [x] retext
- [ ] scudcloud
- [ ] seexpr
- [ ] shotcut
- [ ] sl1-to-photon
- [ ] sonic-pi
- [x] soundtracker
- [x] spyder
- [x] sumorobot-manager
- [x] syncplay
- [ ] tambura
- [ ] tetraproc
- [x] tortoisehg
- [ ] trezor_agent
- [ ] tribler
- [x] tuxguitar
- [ ] urh
- [ ] virtscreen
- [x] vorta
- [x] webbrowser
- [ ] webcamoid
- [x] webmacs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99956
base-commit: 0790b3e4dc797a097175eb14361dab32217c1a00
