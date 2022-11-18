From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.sip:_6.7.1_=E2=86=92_6.7.4?=
Date: Fri, 18 Nov 2022 10:08:54 +0000
Message-ID: <201400.c1319793517@nixpkgs.nixlore.dev>
In-Reply-To: <201400@nixpkgs.nixlore.dev>
References: <201400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201400#issuecomment-1319793517
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run `nix run nixpkgs#nixpkgs-review -- rev HEAD` for 0e90efeddc70837b96241dae1bd585215ce00ec3 on another machine.

ouput
```
$ nix run nixpkgs#nixpkgs-review -- rev HEAD
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 10 (delta 4), reused 6 (delta 4), pack-reused 1
Entpacke Objekte: 100% (10/10), 269.03 KiB | 832.00 KiB/s, fertig.
Von https://github.com/NixOS/nixpkgs
   e9c529c3c5f..bd4bfd814e9  master     -> refs/nixpkgs-review/0
$ git worktree add /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/nixpkgs bd4bfd814e96488febb38b4b4d0549c56b840c7f
Bereite Arbeitsverzeichnis vor (losgelöster HEAD bd4bfd814e9)
Aktualisiere Dateien: 100% (32759/32759), fertig.
HEAD ist jetzt bei bd4bfd814e9 Merge #201522: gnome: fix build on i686
$ nix-env --option system x86_64-linux -f /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 0e90efeddc70837b96241dae1bd585215ce00ec3
Automatischer Merge abgeschlossen; halte, wie gewünscht, vor dem Commit an
$ nix-env --option system x86_64-linux -f /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/nixpkgs -qaP --xml --out-path --show-trace --meta
263 packages updated:
adl aj-snapshot anime-downloader anki ankisyncd asymptote audiality2 backintime-qt cadence calibre carla cemu CharacterCompressor CompBus constant-detune-chorus convertall corrscope cubeb-unstable cura dolphin-emu dolphin-emu dupeguru easyeffects easyeffects eddy electron-cash electrum electrum-grs electrum-ltc faust2jack faust2jaqt faustCompressors faustPhhysicalModeling faustPhysicalModeling ffado firewalld flent flowblade frescobaldi friture fs-uae-launcher giada-unstable git-annex-metadata-gui git-cola gmic-qt-krita gmic-qt-krita gnss-sdr gnuradio gnuradio gnuradio gnuradio gnuradio gnuradio-wrapped gnuradio-wrapped gnuradio-wrapped gr-ais gr-grnet-unstable gr-grnet-unstable gr-limesdr gr-osmosdr gr-rds hikounomizu hplip hplip ihaskell-with-packages inkcut inkcut-inkscape-plugin jack1 jack2 jack2 jackmix jellyfin-mpv-shim kcc kicad kicad kicad-base kicad-base kicad-small kicad-unstable kicad-unstable-small kmymoney knockpy koboredux koboredux krita krita krop labelImg LazyLimiter leo-editor littlegptracker-unstable lsp-plugins ltc-tools luppp maestral-qt manuskript MBdistortion MeerK40t midimonster mkchromecast-unstable mlt mlt mlt mnemosyne mooSpace-unstable nanovna-saver napari octave onionshare openlp openlp-full openshot-qt opensnitch-ui persepolis picard pluginUtils polychromatic puddletag pulseeffects pymol pyspread python3.10-ansible-kernel python3.10-arviz python3.10-augmax-unstable python3.10-binwalk-full python3.10-dalle-mini python3.10-einops python3.10-elegy python3.10-enamlx python3.10-gns3-gui python3.10-jupyter python3.10-lightparam python3.10-mayavi python3.10-napari python3.10-napari-console python3.10-phik python3.10-plover python3.10-pyls-flake8 python3.10-pyls-isort python3.10-pyls-spyder python3.10-pylsp-mypy python3.10-pymc python3.10-pymc python3.10-pyqt-builder python3.10-PyQt5 python3.10-PyQt5 python3.10-PyQt5 python3.10-PyQt6 python3.10-PyQt6_WebEngine python3.10-pyqtgraph python3.10-PyQtWebEngine python3.10-python-lsp-black python3.10-python-lsp-server python3.10-python-poppler-qt5 python3.10-pywebview python3.10-qimage2ndarray python3.10-qnotero python3.10-qreactor-unstable python3.10-qscintilla-qt5 python3.10-qt5reactor python3.10-qtawesome python3.10-qtconsole python3.10-quamash python3.10-scudcloud python310Packages.sip (6.7.1 → 6.7.4) python3.10-spyder python3.10-stytra python3.10-superqt python3.10-treex python3.10-uranium python3.10-vega python3.10-weboob python3.10-woob python3.10-wxPython python3.10-xarray-einstats python3.9-ansible-kernel python3.9-arviz python3.9-augmax-unstable python3.9-binwalk-full python3.9-dalle-mini python3.9-einops python3.9-elegy python3.9-enamlx python3.9-jupyter python3.9-lightparam python3.9-mayavi python3.9-napari python3.9-napari-console python3.9-phik python3.9-pyls-flake8 python3.9-pyls-isort python3.9-pyls-spyder python3.9-pylsp-mypy python3.9-pymc python3.9-pymc python3.9-pyqt-builder python3.9-PyQt5 python3.9-PyQt5 python3.9-PyQt5 python3.9-PyQt6 python3.9-PyQt6_WebEngine python3.9-pyqtgraph python3.9-PyQtWebEngine python3.9-python-lsp-black python3.9-python-lsp-server python3.9-python-poppler-qt5 python3.9-pywebview python3.9-qimage2ndarray python3.9-qreactor-unstable python3.9-qscintilla-qt5 python3.9-qt5reactor python3.9-qtawesome python3.9-qtconsole python3.9-quamash python39Packages.sip (6.7.1 → 6.7.4) python3.9-spyder python3.9-stytra python3.9-superqt python3.9-treex python3.9-uranium python3.9-vega python3.9-weboob python3.9-woob python3.9-wxPython python3.9-xarray-einstats qarte qgis qgis qpaeq qradiolink quarto qutebrowser qutebrowser-unstable rapid-photo-downloader rare retext RhythmDelay rmview sasview shelfMultiBand shotcut sonic-pi soundtracker spyder sumorobot-manager synfigstudio Tambura tetraproc tortoisehg touchosc trackma tribler tuxguitar urh veusz vimiv-qt virtscreen vivisect VoiceOfFaust vorta webcamoid webmacs zrythm

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/build.nix
error: builder for '/nix/store/w8si34fsk14kf7lqjz6f4pd6kfqn2cqr-koboredux-0.7.5.1-Linux.tar.bz2.drv' failed with exit code 1;
       last 10 log lines:
       > Once you have downloaded the file, please use the following command
       > and re-run the installation:
       >
       > nix-prefetch-url file://$PWD/koboredux-0.7.5.1-Linux.tar.bz2
       >
       > Alternatively, install the "koboredux-free" package, which replaces the
       > proprietary assets with a placeholder theme.
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/w8si34fsk14kf7lqjz6f4pd6kfqn2cqr-koboredux-0.7.5.1-Linux.tar.bz2.drv'.
error: builder for '/nix/store/6l1llm8wzc1bkc545349n2s0yhnhcjdf-electrum-grs-4.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/dist /build/source
       > Processing ./Electrum_grs-4.3.1-py3-none-any.whl
       > Requirement already satisfied: certifi in /nix/store/m9yipli9w55dq81lkr63rdippbzjz17f-python3.10-certifi-2022.09.24/lib/python3.10/site-packages (from Electrum-grs==4.3.1) (2022.9.24)
       > Requirement already satisfied: qdarkstyle>=2.7 in /nix/store/0v94h6rsgcxdml2b1hhccfn55wjlzcs9-python3.10-qdarkstyle-3.1/lib/python3.10/site-packages (from Electrum-grs==4.3.1) (3.1)
       > Requirement already satisfied: aiorpcx<0.23,>=0.22.0 in /nix/store/ky98al2ka94kdmbi3m7haq1vb40xsc1g-python3.10-aiorpcx-0.22.1/lib/python3.10/site-packages (from Electrum-grs==4.3.1) (0.22.1)
       > Requirement already satisfied: bitstring in /nix/store/wk7pwa4si2c5sisi2w4sxy5a67fiwzry-python3.10-bitstring-3.1.9/lib/python3.10/site-packages (from Electrum-grs==4.3.1) (3.1.9)
       > Requirement already satisfied: groestlcoin-hash==1.0.3 in /nix/store/bbsslngikm9w5yx5xbyiigf82bsx6kkq-python3.10-groestlcoin_hash-1.0.3/lib/python3.10/site-packages (from Electrum-grs==4.3.1) (1.0.3)
       > ERROR: Could not find a version that satisfies the requirement protobuf<4,>=3.12 (from electrum-grs) (from versions: none)
       > ERROR: No matching distribution found for protobuf<4,>=3.12
       > 
       For full logs, run 'nix log /nix/store/6l1llm8wzc1bkc545349n2s0yhnhcjdf-electrum-grs-4.3.1.drv'.
error: 1 dependencies of derivation '/nix/store/yv8ngdbw7mjizzgj6kxkhc790hg6yb3a-koboredux-0.7.5.1.drv' failed to build
error: builder for '/nix/store/pas5wjmc3gjnj2xmlfk4622hp7k49xn0-constant-detune-chorus-0.1.3.drv' failed with exit code 1;
       last 10 log lines:
       >   start compileMultiSignal
       >
       >              start prepare
       >
       >                         start deBruijn2Sym
       >
       >                    end deBruijn2Sym (duration : 0.00642109)
       >
       >                      start L1 typeAnnotation
       > ERROR3 : n is NaN in an Interval
       For full logs, run 'nix log /nix/store/pas5wjmc3gjnj2xmlfk4622hp7k49xn0-constant-detune-chorus-0.1.3.drv'.
error: builder for '/nix/store/yd90gpz07ggjzwlkzlp5mx6m82w77xly-faustPhhysicalModeling-2.20.2.drv' failed with exit code 2;
       last 10 log lines:
       >          end prepare2 (duration : 0.000119925)
       >
       >         end compileMultiSignal (duration : 0.104139)
       >
       > end generateCode (duration : 0.191731)
       > bass.cpp:13673:10: fatal error: bass.h: No such file or directory
       > 13673 | #include <bass.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:223: bass.o] Error 1
       For full logs, run 'nix log /nix/store/yd90gpz07ggjzwlkzlp5mx6m82w77xly-faustPhhysicalModeling-2.20.2.drv'.
error: builder for '/nix/store/7irsb4g2ii9jb49l0cm32hhip4w1hdng-tortoisehg-6.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/31rw052dq5a4g54qxxashzwrz1dyqy45-tortoisehg-6.2.2-dist
       > checking for references to /build/ in /nix/store/31rw052dq5a4g54qxxashzwrz1dyqy45-tortoisehg-6.2.2-dist...
       > Rewriting #!/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8/bin/python3.10 to #!/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8
       > wrapping `/nix/store/i0hdcv6jclan9s9g49323fpx3iz792dw-tortoisehg-6.2.2/bin/.thg-wrapped'...
       > Rewriting #! /nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash -e to #!/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > test: thg smoke test
       > thg help output was not captured. Seems like package is broken.
       For full logs, run 'nix log /nix/store/7irsb4g2ii9jb49l0cm32hhip4w1hdng-tortoisehg-6.2.2.drv'.
error: builder for '/nix/store/997l0jab1iwvhgqjh96jwzvbln7d4rr6-veusz-3.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > tests/runselftest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8/bin/python3"
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > running build_ext
       > building 'veusz.helpers.threed' extension
       > /nix/store/gzb4ia69n2yxlkgisj4mk7yg3bn9m4wx-python3.10-sip-4.19.25/bin/sip -c build/temp.linux-x86_64-cpython-310/sip-threed -n PyQt5.sip -t Qt_5_15_0 -t WS_X11 -I /nix/store/g17g1mgf0kpgzbfq9dnn58ms4c40b0nl-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings veusz/helpers/src/threed/threed.sip
       > sip: /nix/store/g17g1mgf0kpgzbfq9dnn58ms4c40b0nl-python3.10-PyQt5-5.15.7/lib/python3.10/site-packages/PyQt5/bindings/QtCore/QtCoremod.sip:23: syntax error
       > error: command '/nix/store/gzb4ia69n2yxlkgisj4mk7yg3bn9m4wx-python3.10-sip-4.19.25/bin/sip' failed with exit code 1
       For full logs, run 'nix log /nix/store/997l0jab1iwvhgqjh96jwzvbln7d4rr6-veusz-3.3.1.drv'.
error: 6 dependencies of derivation '/nix/store/xiyfqscdwsfgrj6jg2a7mmfscnm65792-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rvmwwj0vyivpvn5kz5kbmn1lnpb4jw7c-review-shell.drv' failed to build
8 packages marked as broken and skipped:
dolphinEmuMaster gmic_krita_qt jack2Full kicad-with-packages3d krita-beta pulseeffects-pw python310Packages.pymc3 python39Packages.pymc3

6 packages failed to build:
electrum-grs faustStk koboredux magnetophonDSP.ConstantDetuneChorus tortoisehg veusz

246 packages built:
adl aj-snapshot anime-downloader anki ankisyncd asymptote audiality2 backintime cadence calibre carla cemu convertall corrscope cubeb cura dolphin-emu-beta dupeguru easyeffects eddy electron-cash electrum electrum-ltc faust2jack faust2jaqt faustPhysicalModeling ffado firewalld-gui flent flowblade frescobaldi friture fsuae-launcher giada git-annex-metadata-gui git-cola gmic-qt-krita gns3-gui gnss-sdr gnuradio gnuradio3_8 gnuradio3_8Packages.ais gnuradio3_8Packages.gnuradio gnuradio3_8Packages.grnet gnuradio3_8Packages.limesdr gnuradio3_8Packages.osmosdr gnuradio3_8Packages.rds gnuradio3_9 gnuradioMinimal gnuradio3_9Packages.gnuradio gnuradio3_9Packages.grnet gnuradioPackages.gnuradio hikounomizu hplip hplipWithPlugin ihaskell inkcut inkscape-extensions.inkcut jack1 jack2 jackmix_jack1 jellyfin-mpv-shim kcc kicad kicad-small kicad-unstable kicad-unstable-small kmymoney knockpy koboredux-free krita krop labelImg leo-editor littlegptracker lsp-plugins ltc-tools luppp maestral-gui magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand manuskript meerk40t midimonster mkchromecast mlt mnemosyne mooSpace nanovna-saver napari octavePackages.audio onionshare-gui openlp openlpFull openshot-qt opensnitch-ui persepolis picard plover.dev polychromatic puddletag pulseeffects-legacy pymol pyspread python310Packages.ansible-kernel python310Packages.arviz python310Packages.augmax python310Packages.binwalk-full python310Packages.dalle-mini python310Packages.einops python310Packages.elegy python310Packages.enamlx python310Packages.jupyter python310Packages.kicad python310Packages.lightparam python310Packages.mayavi python310Packages.mlt python310Packages.napari-console python310Packages.phik python310Packages.poppler-qt5 python310Packages.pyls-flake8 python310Packages.pyls-isort python310Packages.pyls-spyder python310Packages.pylsp-mypy python310Packages.pymc python310Packages.pyqt-builder python310Packages.pyqt5 python310Packages.pyqt5_with_qtmultimedia python310Packages.pyqt5_with_qtwebkit python310Packages.pyqt6 python310Packages.pyqt6-webengine python310Packages.pyqtgraph python310Packages.pyqtwebengine python310Packages.python-lsp-black python310Packages.python-lsp-server python310Packages.pywebview python310Packages.qimage2ndarray python310Packages.qreactor python310Packages.qscintilla python310Packages.qt5reactor python310Packages.qtawesome python310Packages.qtconsole python310Packages.quamash python310Packages.sip spyder python310Packages.stytra python310Packages.superqt python310Packages.treex python310Packages.uranium python310Packages.vega python310Packages.weboob python310Packages.woob python310Packages.wxPython_4_2 python310Packages.xarray-einstats python39Packages.ansible-kernel python39Packages.arviz python39Packages.augmax python39Packages.binwalk-full python39Packages.dalle-mini python39Packages.einops python39Packages.elegy python39Packages.enamlx python39Packages.jupyter python39Packages.kicad python39Packages.lightparam python39Packages.mayavi python39Packages.mlt python39Packages.napari python39Packages.napari-console python39Packages.phik python39Packages.poppler-qt5 python39Packages.pyls-flake8 python39Packages.pyls-isort python39Packages.pyls-spyder python39Packages.pylsp-mypy python39Packages.pymc python39Packages.pyqt-builder python39Packages.pyqt5 python39Packages.pyqt5_with_qtmultimedia python39Packages.pyqt5_with_qtwebkit python39Packages.pyqt6 python39Packages.pyqt6-webengine python39Packages.pyqtgraph python39Packages.pyqtwebengine python39Packages.python-lsp-black python39Packages.python-lsp-server python39Packages.pywebview python39Packages.qimage2ndarray python39Packages.qreactor python39Packages.qscintilla python39Packages.qt5reactor python39Packages.qtawesome python39Packages.qtconsole python39Packages.quamash python39Packages.sip python39Packages.spyder python39Packages.stytra python39Packages.superqt python39Packages.treex python39Packages.uranium python39Packages.vega python39Packages.weboob python39Packages.woob python39Packages.wxPython_4_2 python39Packages.xarray-einstats qarte qgis qgis-ltr qnotero qpaeq qradiolink quarto qutebrowser qutebrowser-qt6 rapid-photo-downloader rare retext rmview sasview scudcloud shotcut sonic-pi soundtracker sumorobot-manager synfigstudio tambura tetraproc touchosc trackma-qt tribler tuxguitar urh vimiv-qt virtscreen vivisect vorta webcamoid webmacs zrythm

error: build log of '/nix/store/yv8ngdbw7mjizzgj6kxkhc790hg6yb3a-koboredux-0.7.5.1.drv' is not available
error: build log of '/nix/store/xpk4x05nlzkm5lp4lxl29i889infg9ss-koboredux-0.7.5.1' is not available
$ /nix/store/1vjgb0hhkairrf8fjr2yf6n5859jrmqr-nix-2.11.0/bin/nix-shell /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/shell.nix
error: Package ‘hplip-3.22.6’ in /home/das-g/.cache/nixpkgs-review/rev-0e90efeddc70837b96241dae1bd585215ce00ec3-1/nixpkgs/pkgs/misc/drivers/hplip/default.nix:269 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "hplip"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
$ git worktree prune
```
### tl;dr:

Of 263 packages updated by this change:

- 8 packages marked as broken and skipped:
  - dolphinEmuMaster
  - gmic_krita_qt
  - jack2Full
  - kicad-with-packages3d
  - krita-beta
  - pulseeffects-pw
  - python310Packages.pymc3
  - python39Packages.pymc3

- 6 packages failed to build:
  - electrum-grs
  - faustStk
  - koboredux
  - magnetophonDSP.ConstantDetuneChorus
  - tortoisehg
  - veusz

- 246 packages built
