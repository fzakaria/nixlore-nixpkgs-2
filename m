From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Lomiri Desktop Environment
Date: Fri, 13 Oct 2023 10:20:35 +0000
Message-ID: <260859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260859
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Project description

Lomiri is a continuation of Canonical's Unity8 desktop environment. It's based on:
- Qt5 (Qt6 support is being considered)
- Mir (currently Mir 1.x & Mir-protocol, Mir 2.x & Wayland is being worked on)
- Ayatana Indicators (continuation of Canonical's Application Indicators)

Corresponding RFP: #99090

---

I have a working version of Lomiri in a branch, with too many commits & inits to nicely upstream. I've started upstreaming individual packages, but progress has been slow and likely not very transparent. I would like to use this issue to track the progress of individually upstreaming all the components needed to make enabling Lomiri as easy as i.e. XFCE.

#### Overview of needed packages

- [x] `accounts-qml-module`: #260897
- [ ] `address-book-app`
- [ ] `address-book-service`
- [ ] `ayatana-indicator-application`
- [x] `ayatana-indicator-bluetooth`: #336982
- [x] `ayatana-indicator-datetime`: #277825
- [x] `ayatana-indicator-display`: #305516
- [ ] `ayatana-indicator-keyboard`: #304614
- [x] `ayatana-indicator-messages`: #243476
- [ ] `ayatana-indicator-notifications`
- [x] `ayatana-indicator-power`: #305092
- [ ] `ayatana-indicator-printers`
- [x] `ayatana-indicator-session`: #283543
- [x] `ayatana-indicator-sound`: #305127
- [x] `biometryd`: #261018
- [x] `buteo-syncfw`: #366949
- [ ] `buteo-syncfw-qml`(?)
- [x] `cmake-extras`: #236282
- [x] `content-hub`: #262406
- [x] `dbus-cpp`: #260941
- [x] `dbus-test-runner`: #236282
- [ ] `dekko`
- [x] `deviceinfo`: #241265
- [ ] `dialer-app`
- [ ] `dsme`
- [x] `geonames`: #241259
- [x] `gmenuharness`: #236282
- [x] `hfd-service`: #261020
- [x] `history-service`: #261031
- [x] `libayatana-common`:
  - #243307
  - #262118
- [ ] `libcal`
- [ ] `libdsme`
- [x] `libiodata`: #366949
- [ ] `libiphb`
- [ ] `libmce-qt`
- [ ] `libngf`
- [x] `libqtdbusmock`: #236282
- [x] `libqtdbustest`: #236282
- [x] `librda`: #262174
- [x] `libusermetrics`: #241335
- [x] `lomiri`: #292872
- [x] `lomiri-action-api`: #261014
- [x] `lomiri-api`: #236282
- [x] `lomiri-app-launch`: #245803
- [x] `lomiri-calculator-app`: #321046
- [x] `lomiri-calendar-app`: #366949
- [x] `lomiri-camera-app`: #325639
- [x] `lomiri-clock-app`: #323469
- [x] `lomiri-docviewer-app`: #337094
- [x] `lomiri-download-manager`: #245900
- [x] `lomiri-filemanager-app`: #316240
- [x] `lomiri-gallery-app`: #334629
- [ ] `lomiri-indicator-location`: #383205
- [x] `lomiri-indicator-network`: #262895
- [ ] `lomiri-indicator-transfer`: #383771
- [ ] `lomiri-indicator-transfer-buteo`: #383771
- [ ] `lomiri-keyboard`
- [ ] `lomiri-location-service`: #383205
- [x] `lomiri-mediaplayer-app`: #359708
- [x] `lomiri-music-app`: #364958
- [ ] `lomiri-notes-app`
- [x] `lomiri-notifications`: #261036
- [ ] `lomiri-online-accounts`: #340391
- [ ] `lomiri-online-accounts-plugins`: #340391
- [x] `lomiri-polkit-agent`: #325102
- [x] `lomiri-push-qml`: #285876
- [x] `lomiri-schemas`: #245904
- [x] `lomiri-session`: #292872
- [x] `lomiri-settings-components`: #259238
- [x] `lomiri-sounds`: #260947
- [x] `lomiri-system-settings`: #278374
- [ ] `lomiri-system-settings-online-accounts`: #340391
- [x] `lomiri-system-settings-security-privacy`: #278374
- [x] `lomiri-terminal-app`: #247112
- [x] `lomiri-thumbnailer`: #259740
- [x] `lomiri-ui-extras`: #247101
- [x] `lomiri-ui-toolkit`: #241717
- [x] `lomiri-url-dispatcher`: #259377
- [x] `lomiri-wallpapers`: #279454
- [ ] `lomiri-weather-app`: #381300
- [ ] `mce`
- [ ] `mce-dev`
- [ ] `media-hub`
- [x] `mediascanner2`: #261933
- [ ] `messaging-app`
- [x] `morph-browser`: #262433
- [x] `net-cpp`: #260869
- [x] `persistent-cache-cpp`: #259393
- [x] `qdjango`: #237543
- [x] `qmenumodel`: #245911
- [x] `qmltermwidget`
  - #245778
  - #275475
- [x] `qqc2-suru-style`: #260892
- [x] `qtmir`: #259804
- [x] `qtorganizer-mkcal`: #366949
- [x] `qtpim`: #214164
- [x] `qtsystems`: #214179
- [x] `quickflux`: #285553
- [x] `qzxing`: #260886
- [ ] `repowerd`
- [x] `rlottie` needs to expose its CMake module: #280135
- [x] `rlottie-qml`: #285781
- [x] `sailfish-access-control`: #366949
- [ ] `syncevolution`
- [ ] `sync-monitor`
- [x] `telephony-service`: #264844
- [x] `teleports`: #324663
- [x] `timed`: #366949
- [x] `trust-store`: #261919
- [x] `u1db-qt`: #260967
- [ ] `usb_moded`
- [x] `xsct`: #260873

Some of these may not be necessary and only fulfill optional functionalities (I doubt the parts of the SailfishOS stack - `mce`, `buteo-syncfw` etc - are *really* required), I'll have to review the affected reverse dependencies when I upstream them to Nixpkgs.

#### Follow-up issues/notes

- `lomiri-ui-toolkit`, and packages that depend on it via QML, look up locale files from a single, fixed path. Due to how its localisation framework works, QML modules at all levels of a QML dependency tree will use the same locale path. Currently this is patched to `/run/current-system/sw/share/locale` as a short-term solution. Long-term, it would be better to either
  - Patch `lomiri-ui-toolkit`'s locale-finding logic to consider `XDG_DATA_DIRS` and make a setup hook for Lomiri applications that search for & add QML module's prefixes to this variable. This is exactly what KDE does, and the corresponding functionality can more or less be ported from `ki18n`
  - Manually check all QML modules that depend on this functionality and make sure to patch in an infrequently-used API call to `bindtextdomain`, explicitly passing the full prefix for the corresponding package, so none of this functionality relies on the hardcoded path in `lomiri-ui-toolkit`ure non-Lomiri users.
- We should check in all packages if any scripts with a `/bin/sh` slipped through, and patch those. We do have `/bin/sh`, but we shouldn't rely on it.
- keyboard layout is normally queried & set via a Ubuntu-only interface to AccountsService AFAICT. We're patching around this by setting & checking a custom envvar, should look into a better & upstream-compatible way of handling this though.
  - Might be getting better, upstream is moving to Ubuntu-independent, bundled D-Bus/AccountsService properties. Might just need some initialisation

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260859
