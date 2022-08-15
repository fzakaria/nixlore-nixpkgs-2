From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 15 Aug 2022 00:44:56 +0000
Message-ID: <186689.c1214491812@nixpkgs.nixlore.dev>
In-Reply-To: <186689@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#issuecomment-1214491812
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready to go now. Review run:
```
5 packages added:
hook python310Packages.pyqt6 (init at 6.3.1) python310Packages.pyqt6-sip (init at 13.4.0) python39Packages.pyqt6 (init at 6.3.1) python39Packages.pyqt6-sip (init at 13.4.0)

45 packages updated:
beamerpresenter cutemaze fcitx5-chinese-addons fcitx5-configtool fcitx5-qt fcitx5-qt fcitx5-qt fcitx5-unikey fcitx5-with-addons jami-client-qt mozillavpn qt3d qt5compat qtbase qtcharts qtconnectivity qtdatavis3d qtdeclarative qtdoc qtimageformats qtlanguageserver qtlottie qtmultimedia qtnetworkauth qtpositioning qtquick3d qtquicktimeline qtremoteobjects qtscxml qtsensors qtserialbus qtserialport qtshadertools qtsvg qttools qttranslations qtvirtualkeyboard qtwayland qtwebchannel qtwebengine qtwebsockets qtwebview quazip telegram-desktop zint

2 packages marked as broken and skipped:
libsForQt512.fcitx5-qt libsForQt514.fcitx5-qt

48 packages built:
beamerpresenter cutemaze fcitx5-chinese-addons fcitx5-configtool fcitx5-unikey fcitx5-with-addons jami-client-qt libsForQt5.fcitx5-qt mozillavpn python310Packages.pyqt6 python310Packages.pyqt6-sip python39Packages.pyqt6 python39Packages.pyqt6-sip qt6.qmake qt6.qt3d qt6.qt5compat qt6.qtbase qt6.qtcharts qt6.qtconnectivity qt6.qtdatavis3d qt6.qtdeclarative qt6.qtdoc qt6.qtimageformats qt6.qtlanguageserver qt6.qtlottie qt6.qtmultimedia qt6.qtnetworkauth qt6.qtpositioning qt6.qtquick3d qt6.qtquicktimeline qt6.qtremoteobjects qt6.qtscxml qt6.qtsensors qt6.qtserialbus qt6.qtserialport qt6.qtshadertools qt6.qtsvg qt6.qttools qt6.qttranslations qt6.qtvirtualkeyboard qt6.qtwayland qt6.qtwebchannel qt6.qtwebengine qt6.qtwebsockets qt6.qtwebview qt6Packages.quazip tdesktop zint
```
Also got this during the review - might be an issue with the setup hook trying to run qmake for the nixpkgs-review shell? Not sure if this is actually a problem - it should try to run qmake if it's loaded, and nixpkgs-review is trying to include it, it's just that it doesn't make sense in this context.
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/lun/.cache/nixpkgs-review/rev-8a68740f87138cd899e253c8fac9e0fcf6ac7e0e/build.nix
error: builder for '/nix/store/s1c06za276flpvkqrsl2kj78hkxlcr99-review-shell.drv' failed with exit code 1;
       last 10 log lines:
       >   -set <prop> <value> Set persistent property
       >   -unset <prop>  Unset persistent property
       >   -query <prop>  Query persistent property. Show all if <prop> is empty.
       >   -qtconf file   Use file instead of looking for qt6.conf, then qt.conf
       >   -cache file    Use file as cache           [makefile mode only]
       >   -spec spec     Use spec as QMAKESPEC       [makefile mode only]
       >   -nocache       Don't use a cache file      [makefile mode only]
       >   -nodepend      Don't generate dependencies [makefile mode only]
       >   -nomoc         Don't generate moc targets  [makefile mode only]
       >   -nopwd         Don't look for files in pwd [project mode only]
       For full logs, run 'nix log /nix/store/s1c06za276flpvkqrsl2kj78hkxlcr99-review-shell.drv'.
```
