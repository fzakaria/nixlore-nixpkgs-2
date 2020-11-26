From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: Don't use tryEval for packagePlatforms
Date: Thu, 26 Nov 2020 16:38:24 +0000
Message-ID: <105042.c734397224@nixpkgs.nixlore.dev>
In-Reply-To: <105042@nixpkgs.nixlore.dev>
References: <105042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105042#issuecomment-734397224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished the `hydra-eval-jobs` comparison from before and after this change. Previously there were 7622 errors throws, whereas with this change it throws 9104. These are the new errors:
```
AAAAAASomeThingsFailToEvaluate: error: - ThrownError - hydra-eval-jobs\nPlease be informed that this pseudo-package is not the only part of\nNixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs\nwithout some special measures to handle failing packages, like those taken\nby Hydra.\n
alienfx: error: - ThrownError - hydra-eval-jobs\nalienfx has been removed.
amazon-glacier-cmd-interface: error: - ThrownError - hydra-eval-jobs\namazon-glacier-cmd-interface has been removed due to it being unmaintained.
androidsdk_9_0: error: - ThrownError - hydra-eval-jobs\nYou must accept the Android Software Development Kit License Agreement at\nhttps://developer.android.com/studio/terms\nby setting nixpkgs config option 'android_sdk.accept_license = true;'\n
ant-dracula-theme: error: - ThrownError - hydra-eval-jobs\nant-dracula-theme is now dracula-theme, and theme name is Dracula instead of Ant-Dracula.
antimicro: error: - ThrownError - hydra-eval-jobs\nantimicro has been removed as it was broken, see antimicroX instead.
arora: error: - ThrownError - hydra-eval-jobs\narora has been removed.
asterisk_15: error: - ThrownError - hydra-eval-jobs\nasterisk_15: Asterisk 15 is end of life and has been removed.
batti: error: - ThrownError - hydra-eval-jobs\nbatti has been removed from nixpkgs, as it was unmaintained
bazaar: error: - ThrownError - hydra-eval-jobs\nbazaar has been deprecated by breezy.
bazaarTools: error: - ThrownError - hydra-eval-jobs\nbazaar has been deprecated by breezy.
beegfs: error: - ThrownError - hydra-eval-jobs\nbeegfs has been removed.
bionic: error: - AssertionError - hydra-eval-jobs\nat: (12318:12) in file: /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix\n\n 12317|   # TODO(@Ericson2314): Build bionic libc from source\n 12318|   bionic = assert stdenv.hostPlatform.useAndroidPrebuilt;\n      |            ^\n 12319|     pkgs."androidndkPkgs_${stdenv.hostPlatform.ndkVer}".libraries;\n\nassertion '(stdenv).hostPlatform.useAndroidPrebuilt' failed at
bittorrentSync: error: - ThrownError - hydra-eval-jobs\nbittorrentSync has been deprecated by resilio-sync.
bittorrentSync14: error: - ThrownError - hydra-eval-jobs\nbittorrentSync14 has been deprecated by resilio-sync.
bittorrentSync20: error: - ThrownError - hydra-eval-jobs\nbittorrentSync20 has been deprecated by resilio-sync.
bootchart: error: - ThrownError - hydra-eval-jobs\nbootchart has been removed from nixpkgs, as it is without a maintainer
btc1: error: - ThrownError - hydra-eval-jobs\nbtc1 has been removed, it was abandoned by upstream
buildGo112Module: error: - ThrownError - hydra-eval-jobs\nbuildGo112Module has been removed
buildGo112Package: error: - ThrownError - hydra-eval-jobs\nbuildGo112Package has been removed
buildkite-agent2: error: - ThrownError - hydra-eval-jobs\npkgs.buildkite-agent2 has been discontinued. Please use pkgs.buildkite-agent (v3.x)
caddy1: error: - ThrownError - hydra-eval-jobs\ncaddy 1.x has been removed from nixpkgs, as it's unmaintained: https://github.com/caddyserver/caddy/blob/master/.github/SECURITY.md#supported-versions
cargo-tree: error: - ThrownError - hydra-eval-jobs\ncargo-tree has been removed, use the builtin `cargo tree` command instead.
casperjs: error: - ThrownError - hydra-eval-jobs\ncasperjs has been removed, it was abandoned by upstream and broken.
cgmanager: error: - ThrownError - hydra-eval-jobs\ncgmanager was deprecated by lxc and therefore removed from nixpkgs.
chronos: error: - ThrownError - hydra-eval-jobs\nchronos has been removed from nixpkgs, as it was unmaintained
cide: error: - ThrownError - hydra-eval-jobs\ncide was deprecated on 2019-09-11: abandoned by upstream
cinepaint: error: - ThrownError - hydra-eval-jobs\ncinepaint has been removed from nixpkgs, as it was unmaintained
clang-polly: error: - ThrownError - hydra-eval-jobs\nclang-polly: clang is now built with polly-plugin by default
coprthr: error: - ThrownError - hydra-eval-jobs\ncoprthr has been removed.
corebird: error: - ThrownError - hydra-eval-jobs\ncorebird was deprecated 2019-10-02: See https://www.patreon.com/posts/corebirds-future-18921328. Please use Cawbird as replacement.
coredumper: error: - ThrownError - hydra-eval-jobs\ncoredumper has been removed: abandoned by upstream.
cquery: error: - ThrownError - hydra-eval-jobs\ncquery has been removed because it is abandoned by upstream. Consider switching to clangd or ccls instead.
cryptol: error: - ThrownError - hydra-eval-jobs\ncryptol was removed due to prolonged broken build
dbvisualizer: error: - ThrownError - hydra-eval-jobs\ndbvisualizer has been removed from nixpkgs, as it's unmaintained
deepin: error: - ThrownError - hydra-eval-jobs\ndeepin was a work in progress and it has been canceled and removed https://github.com/NixOS/nixpkgs/issues/94870
diffuse: error: - ThrownError - hydra-eval-jobs\ndiffuse has been removed from nixpkgs, as it's unmaintained
dnscrypt-proxy: error: - ThrownError - hydra-eval-jobs\ndnscrypt-proxy has been removed. Please use dnscrypt-proxy2.
dotnetCorePackages.sdk_2_2: error: - ThrownError - hydra-eval-jobs\nDotnet SDK 2.2 is EOL, please use 3.1
draftsight: error: - ThrownError - hydra-eval-jobs\ndraftsight has been removed, no longer available as freeware
dvb_apps: error: - ThrownError - hydra-eval-jobs\ndvb_apps has been removed.
emby: error: - ThrownError - hydra-eval-jobs\nThe Emby derivation has been removed, see jellyfin instead for a free software fork.
facette: error: - ThrownError - hydra-eval-jobs\nfacette has been removed.
fast-neural-doodle: error: - ThrownError - hydra-eval-jobs\nfast-neural-doodle has been removed, as the upstream project has been abandoned
fetchFromGithub: error: - ThrownError - hydra-eval-jobs\nYou meant fetchFromGitHub, with a capital H.
firefox-esr-68: error: - ThrownError - hydra-eval-jobs\nFirefox 68 ESR reached end of life with its final release 68.12esr on 2020-08-25 and was therefore removed from nixpkgs
firestr: error: - ThrownError - hydra-eval-jobs\nfirestr has been removed.
flvtool2: error: - ThrownError - hydra-eval-jobs\nflvtool2 has been removed.
font-droid: error: - ThrownError - hydra-eval-jobs\nfont-droid has been deprecated by noto-fonts
fontconfig-penultimate: error: - ThrownError - hydra-eval-jobs\nfontconfig-penultimate has been removed.\nIt was a fork of the abandoned fontconfig-ultimate.\n
fontconfig-ultimate: error: - ThrownError - hydra-eval-jobs\nfontconfig-ultimate has been removed. The repository has been archived upstream and activity has ceased for several years.\nhttps://github.com/bohoomil/fontconfig-ultimate/issues/171.\n
fontconfig_210: error: - ThrownError - hydra-eval-jobs\nfontconfig 2.10.x hasn't had a release in years, is vulnerable to CVE-2016-5384\nand has only been used for old fontconfig caches.\n
fsfs: error: - ThrownError - hydra-eval-jobs\nIt still does not build
fusesmb: error: - ThrownError - hydra-eval-jobs\nfusesmb is abandoned by upstream
fwupdate: error: - ThrownError - hydra-eval-jobs\nfwupdate was merged into fwupd
gams: error: - AssertionError - hydra-eval-jobs\nat: (3:1) in file: /home/infinisil/src/nixpkgs/pkgs/tools/misc/gams/default.nix\n\n     2| \n     3| assert licenseFile != null;\n      | ^\n     4| \n\nassertion '(licenseFile != null)' failed at
gcc-snapshot: error: - ThrownError - hydra-eval-jobs\ngcc-snapshot: Marked as broken for >2 years, additionally this 'snapshot' pointed to a fairly old one from gcc7.
gccApple: error: - ThrownError - hydra-eval-jobs\ngccApple is no longer supported
gccCrossStageStatic: error: - AssertionError - hydra-eval-jobs\nat: (8985:25) in file: /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix\n\n  8984|   # built with, and use, that cross-compiled libc.\n  8985|   gccCrossStageStatic = assert stdenv.targetPlatform != stdenv.hostPlatform; let\n      |                         ^\n  8986|     libcCross1 =\n\nassertion '((stdenv).targetPlatform != (stdenv).hostPlatform)' failed at
gnome15: error: - ThrownError - hydra-eval-jobs\ngnome15 has been removed from nixpkgs, as it's unmaintained and depends on deprecated libraries.
gnome3.corePackages: error: - ThrownError - hydra-eval-jobs\ngnome3.corePackages is removed since 2019-08-25: please use `services.gnome3.core-shell.enable`
gnome3.gamesPackages: error: - ThrownError - hydra-eval-jobs\ngnome3.gamesPackages is removed since 2019-08-25: please use `services.gnome3.games.enable`
gnome3.gnome-screensaver: error: - ThrownError - hydra-eval-jobs\ngnome-screensaver is deprecated. If you are using GNOME Flashback, it now has a built-in lock screen. If you are using it elsewhere, you can try xscreenlock or other alternatives.
gnome3.mutter328: error: - ThrownError - hydra-eval-jobs\nRemoved as Pantheon is upgraded to mutter334.
gnome3.nautilus-sendto: error: - ThrownError - hydra-eval-jobs\nnautilus-sendto is removed since 2019-09-17: abandoned upstream
gnome3.optionalPackages: error: - ThrownError - hydra-eval-jobs\ngnome3.optionalPackages is removed since 2019-08-25: please use `services.gnome3.core-utilities.enable`
gnome3.vino: error: - ThrownError - hydra-eval-jobs\nvino is deprecated, use gnome-remote-desktop instead.
gnomeExtensions.mediaplayer: error: - ThrownError - hydra-eval-jobs\ngnomeExtensions.mediaplayer deprecated since 2019-09-23: retired upstream https://github.com/JasonLG1979/gnome-shell-extensions-mediaplayer/blob/master/README.md
gnomeExtensions.nohotcorner: error: - ThrownError - hydra-eval-jobs\ngnomeExtensions.nohotcorner removed since 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.
gnunet_git: error: - ThrownError - hydra-eval-jobs\ngnunet_git was removed due to gnunet becoming stable
gnupg20: error: - ThrownError - hydra-eval-jobs\ngnupg20 has been removed from nixpkgs as upstream dropped support on 2017-12-31
go_1_12: error: - ThrownError - hydra-eval-jobs\ngo_1_12 has been removed
gometalinter: error: - ThrownError - hydra-eval-jobs\ngometalinter was abandoned by upstream. Consider switching to golangci-lint instead
gtk-recordmydesktop: error: - ThrownError - hydra-eval-jobs\ngtk-recordmydesktop has been removed from nixpkgs, as it's unmaintained and uses deprecated libraries
haskellPackages.multi-ghc-travis: error: - ThrownError - hydra-eval-jobs\nhaskellPackages.multi-ghc-travis has been renamed to haskell-ci, which is now on hackage
haskellPackages.unbuildable: error: - ThrownError - hydra-eval-jobs\npackage depends on meta package 'unbuildable'
haskellPackages.yarn2nix: error: - ThrownError - hydra-eval-jobs\nyarn2nix is not yet packaged for nixpkgs. See https://github.com/Profpatsch/yarn2nix#yarn2nix
hexen: error: - ThrownError - hydra-eval-jobs\nhexen (SDL port) has been removed: abandoned by upstream.
hydra-flakes: error: - ThrownError - hydra-eval-jobs\nFlakes support has been merged into Hydra's master. Please use\n`pkgs.hydra-unstable` now.\n
jasper: error: - ThrownError - hydra-eval-jobs\njasper has been removed: abandoned upstream with many vulnerabilities
jikes: error: - ThrownError - hydra-eval-jobs\njikes was deprecated on 2019-10-07: abandoned by upstream
julia_07: error: - ThrownError - hydra-eval-jobs\njulia_07 is deprecated in favor of julia_10 LTS
julia_11: error: - ThrownError - hydra-eval-jobs\njulia_11 is deprecated in favor of latest Julia version
jzmq: error: - ThrownError - hydra-eval-jobs\njzmq has been removed from nixpkgs, as it was unmaintained
k9copy: error: - ThrownError - hydra-eval-jobs\nk9copy has been removed from nixpkgs, as there is no upstream activity
kdecoration-viewer: error: - ThrownError - hydra-eval-jobs\nkdecoration-viewer has been removed from nixpkgs, as there is no upstream activity
keymon: error: - ThrownError - hydra-eval-jobs\nkeymon has been removed from nixpkgs, as it's abandoned and archived.
kinetic-cpp-client: error: - ThrownError - hydra-eval-jobs\nkinetic-cpp-client has been removed from nixpkgs, as it's abandoned.
kodi-retroarch-advanced-launchers: error: - AssertionError - hydra-eval-jobs\nat: (3:1) in file: /home/infinisil/src/nixpkgs/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix\n\n     2| \n     3| assert cores != [];\n      | ^\n     4| \n\nassertion '(cores != [ ])' failed at
leksah: error: - ThrownError - hydra-eval-jobs\nTo use leksah, refer to the instructions in https://github.com/leksah/leksah.
libcCross: error: - AssertionError - hydra-eval-jobs\nat: (12977:15) in file: /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix\n\n 12976| \n 12977|   libcCross = assert stdenv.targetPlatform != stdenv.buildPlatform; libcCrossChooser stdenv.targetPlatform.libc;\n      |               ^\n 12978| \n\nassertion '((stdenv).targetPlatform != (stdenv).buildPlatform)' failed at
libcroco: error: - ThrownError - hydra-eval-jobs\nlibcroco has been removed as it's no longer used in any derivations.
libindicate: error: - ThrownError - hydra-eval-jobs\nlibindacate has been removed from nixpkgs, as it's abandoned and uses deprecated libraries
libindicate-gtk2: error: - ThrownError - hydra-eval-jobs\nlibindacate-gtk3 has been removed from nixpkgs, as it's abandoned and uses deprecated libraries
libindicate-gtk3: error: - ThrownError - hydra-eval-jobs\nlibindacate-gtk2 has been removed from nixpkgs, as it's abandoned and uses deprecated libraries
libqmatrixclient: error: - ThrownError - hydra-eval-jobs\nlibqmatrixclient was renamed to libquotient
libsexy: error: - ThrownError - hydra-eval-jobs\nlibsexy has been removed from nixpkgs, as it's abandoned and no package needed it.
libstdcxxHook: error: - ThrownError - hydra-eval-jobs\nlibstdcxx hook has been removed because cc-wrapper is now directly aware of the c++ standard library intended to be used.
libtensorflow: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
libtxc_dxtn: error: - ThrownError - hydra-eval-jobs\nlibtxc_dxtn was removed 2020-03-16, now integrated in Mesa
libtxc_dxtn_s2tc: error: - ThrownError - hydra-eval-jobs\nlibtxc_dxtn_s2tc was removed 2020-03-16, now integrated in Mesa
linux-steam-integration: error: - ThrownError - hydra-eval-jobs\nlinux-steam-integration has been removed, as the upstream project has been abandoned
linuxPackages_testing_hardened: error: - ThrownError - hydra-eval-jobs\nlinuxPackages_testing_hardened has been removed, please use linuxPackages_latest_hardened
linux_testing_hardened: error: - ThrownError - hydra-eval-jobs\nlinux_testing_hardened has been removed, please use linux_latest_hardened
llvm-polly: error: - ThrownError - hydra-eval-jobs\nllvm-polly: clang is now built with polly-plugin by default
loadcaffe: error: - ThrownError - hydra-eval-jobs\nloadcaffe has been removed, as the upstream project has been abandoned
lxappearance-gtk3: error: - ThrownError - hydra-eval-jobs\nlxappearance-gtk3 has been removed. Use lxappearance instead, which now defaults to Gtk3
marathon: error: - ThrownError - hydra-eval-jobs\nmarathon has been removed from nixpkgs, as it's unmaintained
matcha: error: - ThrownError - hydra-eval-jobs\nmatcha was renamed to matcha-gtk-theme
mathics: error: - ThrownError - hydra-eval-jobs\nmathics has been removed from nixpkgs, as it's unmaintained
mbedtls_1_3: error: - ThrownError - hydra-eval-jobs\nmbedtls_1_3 is end of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0
mcgrid: error: - ThrownError - hydra-eval-jobs\nmcgrid has been removed from nixpkgs, as it's not compatible with rivet 3
mcomix: error: - ThrownError - hydra-eval-jobs\nmcomix has been removed from nixpkgs, as it's unmaintained
mesos: error: - ThrownError - hydra-eval-jobs\nmesos has been removed from nixpkgs, as it's unmaintained
mirage: error: - ThrownError - hydra-eval-jobs\nmirage has been femoved from nixpkgs, as it's unmaintained
mist: error: - ThrownError - hydra-eval-jobs\nmist has been removed as the upstream project has been abandoned, see https://github.com/ethereum/mist#mist-browser-deprecated
moby: error: - ThrownError - hydra-eval-jobs\nmoby has been removed, merged into linuxkit in 2018.  Use linuxkit instead.
mono-zeroconf: error: - ThrownError - hydra-eval-jobs\nmono-zeroconf was deprecated on 2019-09-20: abandoned by upstream.
mopidy-local-images: error: - ThrownError - hydra-eval-jobs\nmopidy-local-images has been removed as it's unmaintained. It's functionality has been merged into the mopidy-local extension.
mopidy-local-sqlite: error: - ThrownError - hydra-eval-jobs\nmopidy-local-sqlite has been removed as it's unmaintained. It's functionality has been merged into the mopidy-local extension.
neoload: error: - ThrownError - hydra-eval-jobs\nYou have to accept the neoload EULA at\nhttps://www.neotys.com/documents/legal/eula/neoload/eula_en.html\nby setting nixpkgs config option 'neoload.accept_license = true';\n
netease-cloud-music: error: - ThrownError - hydra-eval-jobs\nnetease-cloud-music has been removed together with deepin
neutral-style: error: - ThrownError - hydra-eval-jobs\nneural-style has been removed, as the upstream project has been abandoned
nextcloud17: error: - ThrownError - hydra-eval-jobs\nNextcloud v17 has been removed from `nixpkgs` as the support for it will be dropped\nby upstream within the lifetime of NixOS 20.09[1]. Please upgrade to Nextcloud v18 by\ndeclaring\n\n    services.nextcloud.package = pkgs.nextcloud18;\n\nin your NixOS config.\n\n[1] https://docs.nextcloud.com/server/18/admin_manual/release_schedule.html\n
nix-repl: error: - ThrownError - hydra-eval-jobs\nnix-repl has been removed because it's not maintained anymore, ugrade your Nix installation to a newer version and use `nix repl` instead. Also see https://github.com/NixOS/nixpkgs/pull/44903
nylas-mail-bin: error: - ThrownError - hydra-eval-jobs\nnylas-mail-bin was deprecated on 2019-09-11: abandoned by upstream
oblogout: error: - ThrownError - hydra-eval-jobs\noblogout has been removed from nixpkgs, as it's archived upstream.
octoprint-plugins: error: - ThrownError - hydra-eval-jobs\noctoprint-plugins are now part of the octoprint.python.pkgs package set.
oracleXE: error: - ThrownError - hydra-eval-jobs\noracleXE has been removed, as it's heavily outdated and unmaintained.
oraclejdk8psu: error: - ThrownError - hydra-eval-jobs\noraclejdk8psu: The *psu versions of oraclejdk aren't provided by upstream anymore and were therefore removed!\n
oraclejdk8psu_distro: error: - ThrownError - hydra-eval-jobs\noraclejdk8psu: The *psu versions of oraclejdk aren't provided by upstream anymore and were therefore removed!\n
oraclejre8psu: error: - ThrownError - hydra-eval-jobs\noraclejdk8psu: The *psu versions of oraclejdk aren't provided by upstream anymore and were therefore removed!\n
osquery: error: - ThrownError - hydra-eval-jobs\nosquery has been removed.
otter-browser: error: - ThrownError - hydra-eval-jobs\notter-browser has been removed from nixpkgs, as it was unmaintained
pantheon.cerbere: error: - ThrownError - hydra-eval-jobs\nCerbere is now obsolete https://github.com/elementary/cerbere/releases/tag/2.5.1.
pdf2htmlEx: error: - ThrownError - hydra-eval-jobs\npdf2htmlEx has been removed from nixpkgs, as it was unmaintained
phonon: error: - ThrownError - hydra-eval-jobs\nphonon: Please use libsForQt5.phonon, as Qt4 support in this package has been removed.
phonon-backend-gstreamer: error: - ThrownError - hydra-eval-jobs\nphonon-backend-gstreamer: Please use libsForQt5.phonon-backend-gstreamer, as Qt4 support in this package has been removed.
phonon-backend-vlc: error: - ThrownError - hydra-eval-jobs\nphonon-backend-vlc: Please use libsForQt5.phonon-backend-vlc, as Qt4 support in this package has been removed.
php-embed: error: - ThrownError - hydra-eval-jobs\nphp*-embed has been dropped, you can build something similar\nwith the following snippet:\nphp74.override { embedSupport = true; apxs2Support = false; }\n
php-unit: error: - ThrownError - hydra-eval-jobs\nphp*-unit has been dropped, you can build something similar with\nthe following snippet:\nphp74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}\n
php73-embed: error: - ThrownError - hydra-eval-jobs\nphp*-embed has been dropped, you can build something similar\nwith the following snippet:\nphp74.override { embedSupport = true; apxs2Support = false; }\n
php73-unit: error: - ThrownError - hydra-eval-jobs\nphp*-unit has been dropped, you can build something similar with\nthe following snippet:\nphp74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}\n
php73Packages-embed: error: - ThrownError - hydra-eval-jobs\nphp*Packages-embed has been dropped, you can build something\nsimilar with the following snippet:\n(php74.override { embedSupport = true; apxs2Support = false; }).packages\n
php73Packages-unit: error: - ThrownError - hydra-eval-jobs\nphp*Packages-unit has been dropped, you can build something\n similar with this following snippet:\n(php74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}).packages\n
php74-embed: error: - ThrownError - hydra-eval-jobs\nphp*-embed has been dropped, you can build something similar\nwith the following snippet:\nphp74.override { embedSupport = true; apxs2Support = false; }\n
php74-unit: error: - ThrownError - hydra-eval-jobs\nphp*-unit has been dropped, you can build something similar with\nthe following snippet:\nphp74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}\n
php74Packages-embed: error: - ThrownError - hydra-eval-jobs\nphp*Packages-embed has been dropped, you can build something\nsimilar with the following snippet:\n(php74.override { embedSupport = true; apxs2Support = false; }).packages\n
php74Packages-unit: error: - ThrownError - hydra-eval-jobs\nphp*Packages-unit has been dropped, you can build something\n similar with this following snippet:\n(php74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}).packages\n
phpPackages-embed: error: - ThrownError - hydra-eval-jobs\nphp*Packages-embed has been dropped, you can build something\nsimilar with the following snippet:\n(php74.override { embedSupport = true; apxs2Support = false; }).packages\n
phpPackages-unit: error: - ThrownError - hydra-eval-jobs\nphp*Packages-unit has been dropped, you can build something\n similar with this following snippet:\n(php74.override {\n  embedSupport = true;\n  apxs2Support = false;\n  systemdSupport = false;\n  phpdbgSupport = false;\n  cgiSupport = false;\n  fpmSupport = false;\n}).packages\n
planetary_annihilation: error: - AssertionError - hydra-eval-jobs\nat: (5:1) in file: /home/infinisil/src/nixpkgs/pkgs/games/planetaryannihilation/default.nix\n\n     4| # TODO: use dynamic attributes once Nix 1.7 is out\n     5| assert ((config.planetary_annihilation or null).url or null) != null;\n      | ^\n     6| assert ((config.planetary_annihilation or null).sha256 or null) != null;\n\nassertion '(((config).planetary_annihilation or (null)).url or (null) != null)' failed at
pmenu: error: - ThrownError - hydra-eval-jobs\npmenu has been removed from nixpkgs, as its maintainer is no longer interested in the package.
postgresql100: error: - ThrownError - hydra-eval-jobs\npostgresql100 was deprecated on 2018-10-21: use postgresql_10 instead
ppl-address-book: error: - ThrownError - hydra-eval-jobs\nppl-address-book deprecated on 2019-05-02: abandoned by upstream.
pycangjie: error: - ThrownError - hydra-eval-jobs\npycangjie not supported for interpreter python2.7
pynagsystemd: error: - ThrownError - hydra-eval-jobs\npynagsystemd was removed as it was unmaintained and incompatible with recent systemd versions. Instead use its fork check_systemd.
python27Packages.GitPython: error: - ThrownError - hydra-eval-jobs\nGitPython-3.1.11 not supported for interpreter python2.7
python27Packages.HAP-python: error: - ThrownError - hydra-eval-jobs\nHAP-python-2.9.2 not supported for interpreter python2.7
python27Packages.JPype1: error: - ThrownError - hydra-eval-jobs\nJPype1-1.0.2 not supported for interpreter python2.7
python27Packages.Nikola: error: - ThrownError - hydra-eval-jobs\nNikola-8.1.1 not supported for interpreter python2.7
python27Packages.Pweave: error: - ThrownError - hydra-eval-jobs\nPweave-0.30.3 not supported for interpreter python2.7
python27Packages.PyChromecast: error: - ThrownError - hydra-eval-jobs\nPyChromecast-7.5.1 not supported for interpreter python2.7
python27Packages.PyGithub: error: - ThrownError - hydra-eval-jobs\nPyGithub-1.51 not supported for interpreter python2.7
python27Packages.PyRMVtransport: error: - ThrownError - hydra-eval-jobs\nPyRMVtransport-0.2.10 not supported for interpreter python2.7
python27Packages.Pyro5: error: - ThrownError - hydra-eval-jobs\nPyro5-5.11 not supported for interpreter python2.7
python27Packages.Quandl: error: - ThrownError - hydra-eval-jobs\nquandl-3.5.0 not supported for interpreter python2.7
python27Packages.abodepy: error: - ThrownError - hydra-eval-jobs\nabodepy-1.2.0 not supported for interpreter python2.7
python27Packages.accupy: error: - ThrownError - hydra-eval-jobs\naccupy-0.3.3 not supported for interpreter python2.7
python27Packages.accuweather: error: - ThrownError - hydra-eval-jobs\naccuweather-0.0.11 not supported for interpreter python2.7
python27Packages.acoustics: error: - ThrownError - hydra-eval-jobs\nacoustics-0.2.4.post0 not supported for interpreter python2.7
python27Packages.adb-shell: error: - ThrownError - hydra-eval-jobs\nadb-shell-0.2.3 not supported for interpreter python2.7
python27Packages.adguardhome: error: - ThrownError - hydra-eval-jobs\nadguardhome-0.4.2 not supported for interpreter python2.7
python27Packages.afdko: error: - ThrownError - hydra-eval-jobs\nafdko-3.5.1 not supported for interpreter python2.7
python27Packages.aioamqp: error: - ThrownError - hydra-eval-jobs\naioamqp-0.14.0 not supported for interpreter python2.7
python27Packages.aioconsole: error: - ThrownError - hydra-eval-jobs\naioconsole-0.3.1 not supported for interpreter python2.7
python27Packages.aiocontextvars: error: - ThrownError - hydra-eval-jobs\naiocontextvars-0.2.2 not supported for interpreter python2.7
python27Packages.aioesphomeapi: error: - ThrownError - hydra-eval-jobs\naioesphomeapi-2.6.3 not supported for interpreter python2.7
python27Packages.aioextensions: error: - ThrownError - hydra-eval-jobs\naioextensions-20.11.1621472 not supported for interpreter python2.7
python27Packages.aiofiles: error: - ThrownError - hydra-eval-jobs\naiofiles-0.5.0 not supported for interpreter python2.7
python27Packages.aioftp: error: - ThrownError - hydra-eval-jobs\naioftp-0.18.1 not supported for interpreter python2.7
python27Packages.aioh2: error: - ThrownError - hydra-eval-jobs\naioh2-0.2.2 not supported for interpreter python2.7
python27Packages.aioharmony: error: - ThrownError - hydra-eval-jobs\naioharmony-0.2.6 not supported for interpreter python2.7
python27Packages.aiohttp: error: - ThrownError - hydra-eval-jobs\naiohttp-3.6.3 not supported for interpreter python2.7
python27Packages.aiohttp-cors: error: - ThrownError - hydra-eval-jobs\naiohttp-cors-0.7.0 not supported for interpreter python2.7
python27Packages.aiohttp-socks: error: - ThrownError - hydra-eval-jobs\naiohttp-socks-0.3.9 not supported for interpreter python2.7
python27Packages.aioimaplib: error: - ThrownError - hydra-eval-jobs\naioimaplib-0.7.15 not supported for interpreter python2.7
python27Packages.aiojobs: error: - ThrownError - hydra-eval-jobs\naiojobs-0.2.2 not supported for interpreter python2.7
python27Packages.aiokafka: error: - ThrownError - hydra-eval-jobs\naiokafka-0.7.0 not supported for interpreter python2.7
python27Packages.aiolifx: error: - ThrownError - hydra-eval-jobs\naiolifx-0.6.8 not supported for interpreter python2.7
python27Packages.aiolifx-effects: error: - ThrownError - hydra-eval-jobs\naiolifx-effects-0.2.1 not supported for interpreter python2.7
python27Packages.aiomysql: error: - ThrownError - hydra-eval-jobs\naiomysql-0.0.20 not supported for interpreter python2.7
python27Packages.aionotify: error: - ThrownError - hydra-eval-jobs\naionotify-0.2.0 not supported for interpreter python2.7
python27Packages.aioprocessing: error: - ThrownError - hydra-eval-jobs\naioprocessing-1.0.1 not supported for interpreter python2.7
python27Packages.aioredis: error: - ThrownError - hydra-eval-jobs\naioredis-1.3.1 not supported for interpreter python2.7
python27Packages.aioresponses: error: - ThrownError - hydra-eval-jobs\naioresponses-0.7.1 not supported for interpreter python2.7
python27Packages.aiorpcx: error: - ThrownError - hydra-eval-jobs\naiorpcx-0.18.4 not supported for interpreter python2.7
python27Packages.aiorun: error: - ThrownError - hydra-eval-jobs\naiorun-2020.6.1 not supported for interpreter python2.7
python27Packages.aiosmtpd: error: - ThrownError - hydra-eval-jobs\naiosmtpd-1.2.1 not supported for interpreter python2.7
python27Packages.aiosqlite: error: - ThrownError - hydra-eval-jobs\naiosqlite-0.12.0 not supported for interpreter python2.7
python27Packages.aiounifi: error: - ThrownError - hydra-eval-jobs\naiounifi-25 not supported for interpreter python2.7
python27Packages.aiounittest: error: - ThrownError - hydra-eval-jobs\naiounittest-1.3.1 not supported for interpreter python2.7
python27Packages.aiozeroconf: error: - ThrownError - hydra-eval-jobs\naiozeroconf-0.1.8 not supported for interpreter python2.7
python27Packages.alarmdecoder: error: - ThrownError - hydra-eval-jobs\nalarmdecoder-1.13.9 not supported for interpreter python2.7
python27Packages.alerta: error: - ThrownError - hydra-eval-jobs\nalerta-8.0.0 not supported for interpreter python2.7
python27Packages.alerta-server: error: - ThrownError - hydra-eval-jobs\nalerta-server-8.1.0 not supported for interpreter python2.7
python27Packages.algebraic-data-types: error: - ThrownError - hydra-eval-jobs\nalgebraic-data-types-0.1.1 not supported for interpreter python2.7
python27Packages.alot: error: - ThrownError - hydra-eval-jobs\nalot-0.9.1 not supported for interpreter python2.7
python27Packages.altair: error: - ThrownError - hydra-eval-jobs\naltair-4.1.0 not supported for interpreter python2.7
python27Packages.ansible-lint: error: - ThrownError - hydra-eval-jobs\nansible-lint-4.3.7 not supported for interpreter python2.7
python27Packages.antlr4-python3-runtime: error: - ThrownError - hydra-eval-jobs\nantlr4-python3-runtime-4.8 not supported for interpreter python2.7
python27Packages.anyio: error: - ThrownError - hydra-eval-jobs\nanyio-2.0.2 not supported for interpreter python2.7
python27Packages.apache-airflow: error: - ThrownError - hydra-eval-jobs\napache-airflow-1.10.5 not supported for interpreter python2.7
python27Packages.arelle: error: - ThrownError - hydra-eval-jobs\narelle-18.3 not supported for interpreter python2.7
python27Packages.arelle-headless: error: - ThrownError - hydra-eval-jobs\narelle-headless-18.3 not supported for interpreter python2.7
python27Packages.aresponses: error: - ThrownError - hydra-eval-jobs\naresponses-2.0.0 not supported for interpreter python2.7
python27Packages.aria2p: error: - ThrownError - hydra-eval-jobs\naria2p-0.9.1 not supported for interpreter python2.7
python27Packages.arrayqueues: error: - ThrownError - hydra-eval-jobs\narrayqueues-1.2.0b0 not supported for interpreter python2.7
python27Packages.asdf: error: - ThrownError - hydra-eval-jobs\nasdf-2.7.1 not supported for interpreter python2.7
python27Packages.asgi-csrf: error: - ThrownError - hydra-eval-jobs\nasgi-csrf-0.7.1 not supported for interpreter python2.7
python27Packages.asgiref: error: - ThrownError - hydra-eval-jobs\nasgiref-3.2.10 not supported for interpreter python2.7
python27Packages.astral: error: - ThrownError - hydra-eval-jobs\nastral-2.2 not supported for interpreter python2.7
python27Packages.astropy: error: - ThrownError - hydra-eval-jobs\nastropy-4.0.3 not supported for interpreter python2.7
python27Packages.astropy-helpers: error: - ThrownError - hydra-eval-jobs\nastropy-helpers-4.0.1 not supported for interpreter python2.7
python27Packages.astroquery: error: - ThrownError - hydra-eval-jobs\nastroquery-0.4.1 not supported for interpreter python2.7
python27Packages.async-timeout: error: - ThrownError - hydra-eval-jobs\nasync-timeout-3.0.1 not supported for interpreter python2.7
python27Packages.async-upnp-client: error: - ThrownError - hydra-eval-jobs\nasync-upnp-client-0.14.15 not supported for interpreter python2.7
python27Packages.async_generator: error: - ThrownError - hydra-eval-jobs\nasync_generator-1.10 not supported for interpreter python2.7
python27Packages.async_stagger: error: - ThrownError - hydra-eval-jobs\nasync_stagger-0.3.1 not supported for interpreter python2.7
python27Packages.asyncio-throttle: error: - ThrownError - hydra-eval-jobs\nasyncio-throttle-1.0.1 not supported for interpreter python2.7
python27Packages.asyncpg: error: - ThrownError - hydra-eval-jobs\nasyncpg-0.21.0 not supported for interpreter python2.7
python27Packages.asyncssh: error: - ThrownError - hydra-eval-jobs\nasyncssh-2.4.2 not supported for interpreter python2.7
python27Packages.asynctest: error: - ThrownError - hydra-eval-jobs\nasynctest-0.13.0 not supported for interpreter python2.7
python27Packages.atomman: error: - ThrownError - hydra-eval-jobs\natomman-1.3.0 not supported for interpreter python2.7
python27Packages.atpublic: error: - ThrownError - hydra-eval-jobs\natpublic-2.0 not supported for interpreter python2.7
python27Packages.audio-metadata: error: - ThrownError - hydra-eval-jobs\naudio-metadata-0.11.1 not supported for interpreter python2.7
python27Packages.av: error: - ThrownError - hydra-eval-jobs\nav-8.0.2 not supported for interpreter python2.7
python27Packages.avro-python3: error: - ThrownError - hydra-eval-jobs\navro-python3-1.10.0 not supported for interpreter python2.7
python27Packages.avro3k: error: - ThrownError - hydra-eval-jobs\navro3k-1.7.7-SNAPSHOT not supported for interpreter python2.7
python27Packages.aws-adfs: error: - ThrownError - hydra-eval-jobs\naws-adfs-1.24.5 not supported for interpreter python2.7
python27Packages.azure-core: error: - ThrownError - hydra-eval-jobs\nazure-core-1.8.2 not supported for interpreter python2.7
python27Packages.azure-keyvault: error: - ThrownError - hydra-eval-jobs\nazure-keyvault-4.1.0 not supported for interpreter python2.7
python27Packages.azure-keyvault-administration: error: - ThrownError - hydra-eval-jobs\nazure-keyvault-administration-4.0.0b1 not supported for interpreter python2.7
python27Packages.azure-keyvault-keys: error: - ThrownError - hydra-eval-jobs\nazure-keyvault-keys-4.3.0 not supported for interpreter python2.7
python27Packages.azure-keyvault-secrets: error: - ThrownError - hydra-eval-jobs\nazure-keyvault-secrets-4.2.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-apimanagement: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-apimanagement-0.2.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-appconfiguration: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-appconfiguration-1.0.1 not supported for interpreter python2.7
python27Packages.azure-mgmt-botservice: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-botservice-0.2.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-containerregistry: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-containerregistry-2.8.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-deploymentmanager: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-deploymentmanager-0.2.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-hdinsight: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-hdinsight-2.0.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-imagebuilder: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-imagebuilder-0.4.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-kusto: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-kusto-0.10.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-managedservices: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-managedservices-1.0.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-netapp: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-netapp-0.14.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-network: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-network-16.0.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-privatedns: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-privatedns-0.1.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-redhatopenshift: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-redhatopenshift-0.1.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-resource: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-resource-15.0.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-security: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-security-0.5.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-sqlvirtualmachine: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-sqlvirtualmachine-0.5.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-storage: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-storage-16.0.0 not supported for interpreter python2.7
python27Packages.azure-mgmt-synapse: error: - ThrownError - hydra-eval-jobs\nazure-mgmt-synapse-0.4.0 not supported for interpreter python2.7
python27Packages.azure-multiapi-storage: error: - ThrownError - hydra-eval-jobs\nazure-multiapi-storage-0.4.1 not supported for interpreter python2.7
python27Packages.azure-storage-file-share: error: - ThrownError - hydra-eval-jobs\nazure-storage-file-share-12.2.0 not supported for interpreter python2.7
python27Packages.b2sdk: error: - ThrownError - hydra-eval-jobs\nb2sdk-1.1.4 not supported for interpreter python2.7
python27Packages.babelgladeextractor: error: - ThrownError - hydra-eval-jobs\nbabelgladeextractor-0.7.0 not supported for interpreter python2.7
python27Packages.bandit: error: - ThrownError - hydra-eval-jobs\nbandit-1.6.2 not supported for interpreter python2.7
python27Packages.base58: error: - ThrownError - hydra-eval-jobs\nbase58-2.0.1 not supported for interpreter python2.7
python27Packages.bash_kernel: error: - ThrownError - hydra-eval-jobs\nbash_kernel-0.7.1 not supported for interpreter python2.7
python27Packages.basiciw: error: - ThrownError - hydra-eval-jobs\nbasiciw-0.2.2 not supported for interpreter python2.7
python27Packages.batchgenerators: error: - ThrownError - hydra-eval-jobs\nbatchgenerators-0.20.1 not supported for interpreter python2.7
python27Packages.batchspawner: error: - ThrownError - hydra-eval-jobs\nbatchspawner-1.0.1 not supported for interpreter python2.7
python27Packages.bayesian-optimization: error: - ThrownError - hydra-eval-jobs\nbayesian-optimization-1.2.0 not supported for interpreter python2.7
python27Packages.bayespy: error: - ThrownError - hydra-eval-jobs\nbayespy-0.5.20 not supported for interpreter python2.7
python27Packages.beancount: error: - ThrownError - hydra-eval-jobs\nbeancount-2.3.3 not supported for interpreter python2.7
python27Packages.beancount_docverif: error: - ThrownError - hydra-eval-jobs\nbeancount_docverif-1.0.0 not supported for interpreter python2.7
python27Packages.bedup: error: - ThrownError - hydra-eval-jobs\nbedup-0.10.1 not supported for interpreter python2.7
python27Packages.betacode: error: - ThrownError - hydra-eval-jobs\nbetacode-1.0 not supported for interpreter python2.7
python27Packages.bidict: error: - ThrownError - hydra-eval-jobs\nbidict-0.21.2 not supported for interpreter python2.7
python27Packages.biopython: error: - ThrownError - hydra-eval-jobs\nbiopython-1.78 not supported for interpreter python2.7
python27Packages.bip_utils: error: - ThrownError - hydra-eval-jobs\nbip_utils-1.6.0 not supported for interpreter python2.7
python27Packages.bitcoinlib: error: - ThrownError - hydra-eval-jobs\nbitcoinlib-0.11.0 not supported for interpreter python2.7
python27Packages.black: error: - ThrownError - hydra-eval-jobs\nblack-20.8b1 not supported for interpreter python2.7
python27Packages.black-macchiato: error: - ThrownError - hydra-eval-jobs\nblack-macchiato-1.3.0 not supported for interpreter python2.7
python27Packages.bleak: error: - ThrownError - hydra-eval-jobs\nbleak-0.9.1 not supported for interpreter python2.7
python27Packages.bokeh: error: - ThrownError - hydra-eval-jobs\nbokeh-2.2.3 not supported for interpreter python2.7
python27Packages.boltztrap2: error: - ThrownError - hydra-eval-jobs\nBoltzTraP2-20.7.1 not supported for interpreter python2.7
python27Packages.bravia-tv: error: - ThrownError - hydra-eval-jobs\nbravia-tv-1.0.8 not supported for interpreter python2.7
python27Packages.breathe: error: - ThrownError - hydra-eval-jobs\nbreathe-4.24.0 not supported for interpreter python2.7
python27Packages.brother: error: - ThrownError - hydra-eval-jobs\nbrother-0.1.18 not supported for interpreter python2.7
python27Packages.browser-cookie3: error: - ThrownError - hydra-eval-jobs\nbrowser-cookie3-0.11.4 not supported for interpreter python2.7
python27Packages.bugseverywhere: error: - ThrownError - hydra-eval-jobs\nbugseverywhere has been removed: Abandoned by upstream.
python27Packages.bugsnag: error: - ThrownError - hydra-eval-jobs\nbugsnag-4.0.1 not supported for interpreter python2.7
python27Packages.bugwarrior: error: - ThrownError - hydra-eval-jobs\nbugwarrior-1.7.0 not supported for interpreter python2.7
python27Packages.buildbot: error: - ThrownError - hydra-eval-jobs\nbuildbot-2.8.4 not supported for interpreter python2.7
python27Packages.buildbot-full: error: - ThrownError - hydra-eval-jobs\nbuildbot-2.8.4 not supported for interpreter python2.7
python27Packages.buildbot-pkg: error: - ThrownError - hydra-eval-jobs\nbuildbot-2.8.4 not supported for interpreter python2.7
python27Packages.buildbot-ui: error: - ThrownError - hydra-eval-jobs\nbuildbot-2.8.4 not supported for interpreter python2.7
python27Packages.bwapy: error: - ThrownError - hydra-eval-jobs\nbwapy-0.1.4 not supported for interpreter python2.7
python27Packages.bx-python: error: - ThrownError - hydra-eval-jobs\nbx-python-0.8.9 not supported for interpreter python2.7
python27Packages.bytecode: error: - ThrownError - hydra-eval-jobs\nbytecode-0.11.0 not supported for interpreter python2.7
python27Packages.cadquery: error: - ThrownError - hydra-eval-jobs\ncadquery-2.0 not supported for interpreter python2.7
python27Packages.canonicaljson: error: - ThrownError - hydra-eval-jobs\ncanonicaljson-1.4.0 not supported for interpreter python2.7
python27Packages.casbin: error: - ThrownError - hydra-eval-jobs\ncasbin-0.10.0 not supported for interpreter python2.7
python27Packages.catalogue: error: - ThrownError - hydra-eval-jobs\ncatalogue-2.0.1 not supported for interpreter python2.7
python27Packages.cbeams: error: - ThrownError - hydra-eval-jobs\ncbeams-1.0.3 not supported for interpreter python2.7
python27Packages.cement: error: - ThrownError - hydra-eval-jobs\ncement-3.0.4 not supported for interpreter python2.7
python27Packages.certbot-dns-cloudflare: error: - ThrownError - hydra-eval-jobs\ncertbot-dns-cloudflare-1.9.0 not supported for interpreter python2.7
python27Packages.certbot-dns-rfc2136: error: - ThrownError - hydra-eval-jobs\ncertbot-dns-rfc2136-1.9.0 not supported for interpreter python2.7
python27Packages.certbot-dns-route53: error: - ThrownError - hydra-eval-jobs\ncertbot-dns-route53-1.9.0 not supported for interpreter python2.7
python27Packages.cfgv: error: - ThrownError - hydra-eval-jobs\ncfgv-3.2.0 not supported for interpreter python2.7
python27Packages.chainer: error: - ThrownError - hydra-eval-jobs\nchainer-6.5.0 not supported for interpreter python2.7
python27Packages.channels-redis: error: - ThrownError - hydra-eval-jobs\nchannels-redis-2.4.0 not supported for interpreter python2.7
python27Packages.cheroot: error: - ThrownError - hydra-eval-jobs\ncheroot-8.4.5 not supported for interpreter python2.7
python27Packages.ci-info: error: - ThrownError - hydra-eval-jobs\nci-info-0.2.0 not supported for interpreter python2.7
python27Packages.ci-py: error: - ThrownError - hydra-eval-jobs\nci-py-1.0.0 not supported for interpreter python2.7
python27Packages.cirq: error: - ThrownError - hydra-eval-jobs\ncirq-0.9.1 not supported for interpreter python2.7
python27Packages.ckcc-protocol: error: - ThrownError - hydra-eval-jobs\nckcc-protocol-1.0.2 not supported for interpreter python2.7
python27Packages.click-completion: error: - ThrownError - hydra-eval-jobs\nclick-completion-0.5.2 not supported for interpreter python2.7
python27Packages.clifford: error: - ThrownError - hydra-eval-jobs\nclifford-1.3.1 not supported for interpreter python2.7
python27Packages.clintermission: error: - ThrownError - hydra-eval-jobs\nclintermission-0.2.0 not supported for interpreter python2.7
python27Packages.clldutils: error: - ThrownError - hydra-eval-jobs\nclldutils-3.5.4 not supported for interpreter python2.7
python27Packages.cloudpickle: error: - ThrownError - hydra-eval-jobs\ncloudpickle-1.5.0 not supported for interpreter python2.7
python27Packages.cmd2: error: - ThrownError - hydra-eval-jobs\ncmd2-1.4.0 not supported for interpreter python2.7
python27Packages.construct: error: - ThrownError - hydra-eval-jobs\nconstruct-2.10.56 not supported for interpreter python2.7
python27Packages.contextvars: error: - ThrownError - hydra-eval-jobs\ncontextvars-2.4 not supported for interpreter python2.7
python27Packages.coordinates: error: - ThrownError - hydra-eval-jobs\ncoordinates-0.4.0 not supported for interpreter python2.7
python27Packages.cot: error: - ThrownError - hydra-eval-jobs\ncot-2.2.1 not supported for interpreter python2.7
python27Packages.coveralls: error: - ThrownError - hydra-eval-jobs\ncoveralls-2.1.2 not supported for interpreter python2.7
python27Packages.cozy: error: - ThrownError - hydra-eval-jobs\ncozy-2.0a1 not supported for interpreter python2.7
python27Packages.cppy: error: - ThrownError - hydra-eval-jobs\ncppy-1.1.0 not supported for interpreter python2.7
python27Packages.crashtest: error: - ThrownError - hydra-eval-jobs\ncrashtest-0.3.1 not supported for interpreter python2.7
python27Packages.crate: error: - ThrownError - hydra-eval-jobs\ncrate-0.24.0 not supported for interpreter python2.7
python27Packages.cryptacular: error: - ThrownError - hydra-eval-jobs\ncryptacular-1.5.5 not supported for interpreter python2.7
python27Packages.crytic-compile: error: - ThrownError - hydra-eval-jobs\ncrytic-compile-0.1.9 not supported for interpreter python2.7
python27Packages.cssselect2: error: - ThrownError - hydra-eval-jobs\ncssselect2-0.4.1 not supported for interpreter python2.7
python27Packages.csvs-to-sqlite: error: - ThrownError - hydra-eval-jobs\ncsvs-to-sqlite-1.1 not supported for interpreter python2.7
python27Packages.csvw: error: - ThrownError - hydra-eval-jobs\ncsvw-1.8.1 not supported for interpreter python2.7
python27Packages.cupy: error: - ThrownError - hydra-eval-jobs\ncupy-8.1.0 not supported for interpreter python2.7
python27Packages.curio: error: - ThrownError - hydra-eval-jobs\ncurio-1.2 not supported for interpreter python2.7
python27Packages.cvxpy: error: - ThrownError - hydra-eval-jobs\ncvxpy-1.1.7 not supported for interpreter python2.7
python27Packages.cx_Freeze: error: - ThrownError - hydra-eval-jobs\ncx_Freeze-6.2 not supported for interpreter python2.7
python27Packages.cytoolz: error: - ThrownError - hydra-eval-jobs\ncytoolz-0.11.0 not supported for interpreter python2.7
python27Packages.daphne: error: - ThrownError - hydra-eval-jobs\ndaphne-2.5.0 not supported for interpreter python2.7
python27Packages.dask: error: - ThrownError - hydra-eval-jobs\ndask-2.25.0 not supported for interpreter python2.7
python27Packages.dask-gateway-server: error: - ThrownError - hydra-eval-jobs\ndask-gateway-server-0.9.0 not supported for interpreter python2.7
python27Packages.dask-ml: error: - ThrownError - hydra-eval-jobs\ndask-ml-1.6.0 not supported for interpreter python2.7
python27Packages.databases: error: - ThrownError - hydra-eval-jobs\ndatabases-0.2.6 not supported for interpreter python2.7
python27Packages.dataclasses: error: - ThrownError - hydra-eval-jobs\ndataclasses-0.7 not supported for interpreter python2.7
python27Packages.datatable: error: - ThrownError - hydra-eval-jobs\ndatatable-0.11.0 not supported for interpreter python2.7
python27Packages.debts: error: - ThrownError - hydra-eval-jobs\ndebts-0.5 not supported for interpreter python2.7
python27Packages.deepmerge: error: - ThrownError - hydra-eval-jobs\ndeepmerge-0.1.1 not supported for interpreter python2.7
python27Packages.detox: error: - ThrownError - hydra-eval-jobs\ndetox is no longer maintained, and was broken since may 2019
python27Packages.dftfit: error: - ThrownError - hydra-eval-jobs\ndftfit-0.5.1 not supported for interpreter python2.7
python27Packages.dicom2nifti: error: - ThrownError - hydra-eval-jobs\ndicom2nifti-2.2.8 not supported for interpreter python2.7
python27Packages.digi-xbee: error: - ThrownError - hydra-eval-jobs\ndigi-xbee-1.3.0 not supported for interpreter python2.7
python27Packages.diofant: error: - ThrownError - hydra-eval-jobs\ndiofant-0.10.0 not supported for interpreter python2.7
python27Packages.dipy: error: - ThrownError - hydra-eval-jobs\ndipy-1.3.0 not supported for interpreter python2.7
python27Packages.discordpy: error: - ThrownError - hydra-eval-jobs\ndiscord.py-1.3.4 not supported for interpreter python2.7
python27Packages.diskcache: error: - ThrownError - hydra-eval-jobs\nDjango-2.2.17 not supported for interpreter python2.7
python27Packages.distributed: error: - ThrownError - hydra-eval-jobs\ndistributed-2.30.1 not supported for interpreter python2.7
python27Packages.django: error: - ThrownError - hydra-eval-jobs\nDjango-2.2.17 not supported for interpreter python2.7
python27Packages.django-auth-ldap: error: - ThrownError - hydra-eval-jobs\ndjango-auth-ldap-2.2.0 not supported for interpreter python2.7
python27Packages.django-raster: error: - ThrownError - hydra-eval-jobs\nDjango-2.2.17 not supported for interpreter python2.7
python27Packages.django_2: error: - ThrownError - hydra-eval-jobs\nDjango-2.2.17 not supported for interpreter python2.7
python27Packages.django_3: error: - ThrownError - hydra-eval-jobs\nDjango-3.1.3 not supported for interpreter python2.7
python27Packages.django_modelcluster: error: - ThrownError - hydra-eval-jobs\ndjango-modelcluster-5.1 not supported for interpreter python2.7
python27Packages.django_taggit: error: - ThrownError - hydra-eval-jobs\ndjango-taggit-1.3.0 not supported for interpreter python2.7
python27Packages.djangorestframework: error: - ThrownError - hydra-eval-jobs\ndjangorestframework-3.11.2 not supported for interpreter python2.7
python27Packages.docker-py: error: - ThrownError - hydra-eval-jobs\ndocker-py not supported for interpreter python2.7
python27Packages.dodgy: error: - ThrownError - hydra-eval-jobs\ndodgy-0.2.1 not supported for interpreter python2.7
python27Packages.dogpile_cache: error: - ThrownError - hydra-eval-jobs\ndogpile.cache-1.1.1 not supported for interpreter python2.7
python27Packages.dparse: error: - ThrownError - hydra-eval-jobs\ndparse-0.5.1 not supported for interpreter python2.7
python27Packages.dpath: error: - ThrownError - hydra-eval-jobs\ndpath-2.0.1 not supported for interpreter python2.7
python27Packages.duecredit: error: - ThrownError - hydra-eval-jobs\nduecredit-0.8.0 not supported for interpreter python2.7
python27Packages.dufte: error: - ThrownError - hydra-eval-jobs\ndufte-0.2.9 not supported for interpreter python2.7
python27Packages.dugong: error: - ThrownError - hydra-eval-jobs\ndugong-3.7.5 not supported for interpreter python2.7
python27Packages.dynd: error: - ThrownError - hydra-eval-jobs\ndynd-0.7.2 not supported for interpreter python2.7
python27Packages.ecos: error: - ThrownError - hydra-eval-jobs\necos-2.0.7.post1 not supported for interpreter python2.7
python27Packages.effect: error: - ThrownError - hydra-eval-jobs\neffect-1.1.0 not supported for interpreter python2.7
python27Packages.elementpath: error: - ThrownError - hydra-eval-jobs\nelementpath-2.0.4 not supported for interpreter python2.7
python27Packages.eliot: error: - ThrownError - hydra-eval-jobs\neliot-1.12.0 not supported for interpreter python2.7
python27Packages.emailthreads: error: - ThrownError - hydra-eval-jobs\nemailthreads-0.1.0 not supported for interpreter python2.7
python27Packages.emv: error: - ThrownError - hydra-eval-jobs\nemv-1.0.11 not supported for interpreter python2.7
python27Packages.entrance: error: - ThrownError - hydra-eval-jobs\nentrance-1.1.14 not supported for interpreter python2.7
python27Packages.entrance-with-router-features: error: - ThrownError - hydra-eval-jobs\nentrance-1.1.14 not supported for interpreter python2.7
python27Packages.envisage: error: - ThrownError - hydra-eval-jobs\nenvisage-4.9.2 not supported for interpreter python2.7
python27Packages.etelemetry: error: - ThrownError - hydra-eval-jobs\netelemetry-0.2.1 not supported for interpreter python2.7
python27Packages.etesync: error: - ThrownError - hydra-eval-jobs\netesync-0.12.1 not supported for interpreter python2.7
python27Packages.eth-hash: error: - ThrownError - hydra-eval-jobs\neth-hash-0.2.0 not supported for interpreter python2.7
python27Packages.eth-typing: error: - ThrownError - hydra-eval-jobs\neth-typing-2.2.1 not supported for interpreter python2.7
python27Packages.exchangelib: error: - ThrownError - hydra-eval-jobs\nexchangelib-3.2.1 not supported for interpreter python2.7
python27Packages.executor: error: - ThrownError - hydra-eval-jobs\nexecutor-23.2 not supported for interpreter python2.7
python27Packages.extension-helpers: error: - ThrownError - hydra-eval-jobs\nextension-helpers-0.1 not supported for interpreter python2.7
python27Packages.ezdxf: error: - ThrownError - hydra-eval-jobs\nezdxf-0.12 not supported for interpreter python2.7
python27Packages.facedancer: error: - ThrownError - hydra-eval-jobs\nfacedancer-2019.3.2 not supported for interpreter python2.7
python27Packages.fastapi: error: - ThrownError - hydra-eval-jobs\nfastapi-0.55.1 not supported for interpreter python2.7
python27Packages.fastjsonschema: error: - ThrownError - hydra-eval-jobs\nfastjsonschema-2.14.4 not supported for interpreter python2.7
python27Packages.fastprogress: error: - ThrownError - hydra-eval-jobs\nfastprogress-1.0.0 not supported for interpreter python2.7
python27Packages.fenics: error: - ThrownError - hydra-eval-jobs\ndolfin-2019.1.0 not supported for interpreter python2.7
python27Packages.filemagic: error: - ThrownError - hydra-eval-jobs\nfilemagic-1.6 not supported for interpreter python2.7
python27Packages.filterpy: error: - ThrownError - hydra-eval-jobs\nfilterpy-1.4.5 not supported for interpreter python2.7
python27Packages.finalfusion: error: - ThrownError - hydra-eval-jobs\nfinalfusion-0.7.1 not supported for interpreter python2.7
python27Packages.fints: error: - ThrownError - hydra-eval-jobs\nfints-3.0.0 not supported for interpreter python2.7
python27Packages.flask-api: error: - ThrownError - hydra-eval-jobs\nFlask-API-2.0 not supported for interpreter python2.7
python27Packages.flask-caching: error: - ThrownError - hydra-eval-jobs\nFlask-Caching-1.9.0 not supported for interpreter python2.7
python27Packages.flask-reverse-proxy-fix: error: - ThrownError - hydra-eval-jobs\nflask-reverse-proxy-fix-0.2.1 not supported for interpreter python2.7
python27Packages.flit: error: - ThrownError - hydra-eval-jobs\nflit-2.3.0 not supported for interpreter python2.7
python27Packages.flit-core: error: - ThrownError - hydra-eval-jobs\nflit-core-2.3.0 not supported for interpreter python2.7
python27Packages.flowlogs_reader: error: - ThrownError - hydra-eval-jobs\nflowlogs_reader-2.3.0 not supported for interpreter python2.7
python27Packages.flux-led: error: - ThrownError - hydra-eval-jobs\nflux_led-0.22 not supported for interpreter python2.7
python27Packages.folium: error: - ThrownError - hydra-eval-jobs\nfolium-0.11.0 not supported for interpreter python2.7
python27Packages.fontforge: error: - ThrownError - hydra-eval-jobs\nfontforge not supported for interpreter python2.7
python27Packages.fonttools: error: - ThrownError - hydra-eval-jobs\nfonttools-4.14.0 not supported for interpreter python2.7
python27Packages.fritzconnection: error: - ThrownError - hydra-eval-jobs\nfritzconnection-1.2.1 not supported for interpreter python2.7
python27Packages.fsspec: error: - ThrownError - hydra-eval-jobs\nfsspec-0.8.3 not supported for interpreter python2.7
python27Packages.ftfy: error: - ThrownError - hydra-eval-jobs\nftfy-5.8 not supported for interpreter python2.7
python27Packages.ftputil: error: - ThrownError - hydra-eval-jobs\nftputil-4.0.0 not supported for interpreter python2.7
python27Packages.gdcm: error: - ThrownError - hydra-eval-jobs\ngdcm not supported for interpreter python2.7
python27Packages.geant4: error: - ThrownError - hydra-eval-jobs\ngeant4 not supported for interpreter python2.7
python27Packages.genanki: error: - ThrownError - hydra-eval-jobs\ngenanki-0.9.1 not supported for interpreter python2.7
python27Packages.gensim: error: - ThrownError - hydra-eval-jobs\ngensim-3.8.3 not supported for interpreter python2.7
python27Packages.geoip2: error: - ThrownError - hydra-eval-jobs\ngeoip2-4.1.0 not supported for interpreter python2.7
python27Packages.geopandas: error: - ThrownError - hydra-eval-jobs\ngeopandas-0.8.1 not supported for interpreter python2.7
python27Packages.gidgethub: error: - ThrownError - hydra-eval-jobs\ngidgethub-4.2.0 not supported for interpreter python2.7
python27Packages.git-annex-adapter: error: - ThrownError - hydra-eval-jobs\ngit-annex-adapter-0.2.2 not supported for interpreter python2.7
python27Packages.git-revise: error: - ThrownError - hydra-eval-jobs\ngit-revise-0.6.0 not supported for interpreter python2.7
python27Packages.gitdb: error: - ThrownError - hydra-eval-jobs\ngitdb-4.0.5 not supported for interpreter python2.7
python27Packages.gitdb2: error: - ThrownError - hydra-eval-jobs\ngitdb2 has been deprecated, use gitdb instead.
python27Packages.glances: error: - ThrownError - hydra-eval-jobs\nglances has moved to pkgs.glances
python27Packages.goobook: error: - ThrownError - hydra-eval-jobs\ngoobook-3.5 not supported for interpreter python2.7
python27Packages.goocalendar: error: - ThrownError - hydra-eval-jobs\nGooCalendar-0.7.1 not supported for interpreter python2.7
python27Packages.google-auth-oauthlib: error: - ThrownError - hydra-eval-jobs\ngoogle-auth-oauthlib-0.4.2 not supported for interpreter python2.7
python27Packages.google-cloud-access-context-manager: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-access-context-manager-0.1.2 not supported for interpreter python2.7
python27Packages.google-cloud-org-policy: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-org-policy-0.1.2 not supported for interpreter python2.7
python27Packages.google-crc32c: error: - ThrownError - hydra-eval-jobs\ngoogle-crc32c-1.0.0 not supported for interpreter python2.7
python27Packages.google-music: error: - ThrownError - hydra-eval-jobs\ngoogle-music-3.7.0 not supported for interpreter python2.7
python27Packages.google-music-proto: error: - ThrownError - hydra-eval-jobs\ngoogle-music-proto-2.10.0 not supported for interpreter python2.7
python27Packages.google-music-utils: error: - ThrownError - hydra-eval-jobs\ngoogle-music-utils-2.1.0 not supported for interpreter python2.7
python27Packages.google_api_core: error: - ThrownError - hydra-eval-jobs\ngoogle-api-core-1.22.4 not supported for interpreter python2.7
python27Packages.google_auth: error: - ThrownError - hydra-eval-jobs\ngoogle-auth-1.23.0 not supported for interpreter python2.7
python27Packages.google_cloud_asset: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-asset-2.1.0 not supported for interpreter python2.7
python27Packages.google_cloud_automl: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-automl-2.1.0 not supported for interpreter python2.7
python27Packages.google_cloud_bigquery: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-bigquery-2.1.0 not supported for interpreter python2.7
python27Packages.google_cloud_container: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-container-2.1.0 not supported for interpreter python2.7
python27Packages.google_cloud_core: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-core-1.4.3 not supported for interpreter python2.7
python27Packages.google_cloud_error_reporting: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-error-reporting-1.0.0 not supported for interpreter python2.7
python27Packages.google_cloud_kms: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-kms-2.2.0 not supported for interpreter python2.7
python27Packages.google_cloud_logging: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-logging-1.15.1 not supported for interpreter python2.7
python27Packages.google_cloud_pubsub: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-pubsub-2.1.0 not supported for interpreter python2.7
python27Packages.google_cloud_resource_manager: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-resource-manager-0.30.2 not supported for interpreter python2.7
python27Packages.google_cloud_runtimeconfig: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-runtimeconfig-0.32.0 not supported for interpreter python2.7
python27Packages.google_cloud_spanner: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-spanner-1.19.1 not supported for interpreter python2.7
python27Packages.google_cloud_storage: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-storage-1.33.0 not supported for interpreter python2.7
python27Packages.google_cloud_texttospeech: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-texttospeech-2.2.0 not supported for interpreter python2.7
python27Packages.google_cloud_translate: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-translate-3.0.1 not supported for interpreter python2.7
python27Packages.google_cloud_websecurityscanner: error: - ThrownError - hydra-eval-jobs\ngoogle-cloud-websecurityscanner-1.0.0 not supported for interpreter python2.7
python27Packages.googlemaps: error: - ThrownError - hydra-eval-jobs\ngooglemaps-4.4.2 not supported for interpreter python2.7
python27Packages.gpapi: error: - ThrownError - hydra-eval-jobs\ngpapi-0.4.4 not supported for interpreter python2.7
python27Packages.gplaycli: error: - ThrownError - hydra-eval-jobs\ngplaycli-3.26 not supported for interpreter python2.7
python27Packages.gpxpy: error: - ThrownError - hydra-eval-jobs\ngpxpy-1.4.2 not supported for interpreter python2.7
python27Packages.grammalecte: error: - ThrownError - hydra-eval-jobs\ngrammalecte-0.6.5 not supported for interpreter python2.7
python27Packages.graspologic: error: - ThrownError - hydra-eval-jobs\ngraspologic-0.3 not supported for interpreter python2.7
python27Packages.greatfet: error: - ThrownError - hydra-eval-jobs\nGreatFET-2019.5.1.dev0 not supported for interpreter python2.7
python27Packages.green: error: - ThrownError - hydra-eval-jobs\ngreen-3.2.4 not supported for interpreter python2.7
python27Packages.gssapi: error: - ThrownError - hydra-eval-jobs\ngssapi-1.6.10 not supported for interpreter python2.7
python27Packages.gst-python: error: - ThrownError - hydra-eval-jobs\ngst-python-1.18.0 not supported for interpreter python2.7
python27Packages.gumath: error: - ThrownError - hydra-eval-jobs\ngumath-unstable-2019-08-01 not supported for interpreter python2.7
python27Packages.h5netcdf: error: - ThrownError - hydra-eval-jobs\nh5netcdf-0.8.1 not supported for interpreter python2.7
python27Packages.h5py: error: - ThrownError - hydra-eval-jobs\nh5py-2.10.0 not supported for interpreter python2.7
python27Packages.h5py-mpi: error: - ThrownError - hydra-eval-jobs\nh5py-2.10.0 not supported for interpreter python2.7
python27Packages.ha-ffmpeg: error: - ThrownError - hydra-eval-jobs\nha-ffmpeg-3.0.2 not supported for interpreter python2.7
python27Packages.hbmqtt: error: - ThrownError - hydra-eval-jobs\nhbmqtt-0.9.6 not supported for interpreter python2.7
python27Packages.hcs_utils: error: - ThrownError - hydra-eval-jobs\nhcs_utils-2.0 not supported for interpreter python2.7
python27Packages.heudiconv: error: - ThrownError - hydra-eval-jobs\nheudiconv-0.8.0 not supported for interpreter python2.7
python27Packages.hickle: error: - ThrownError - hydra-eval-jobs\nhickle-4.0.1 not supported for interpreter python2.7
python27Packages.hieroglyph: error: - ThrownError - hydra-eval-jobs\nhieroglyph-2.1.0 not supported for interpreter python2.7
python27Packages.homeassistant-pyozw: error: - ThrownError - hydra-eval-jobs\npython_openzwave-0.4.19 not supported for interpreter python2.7
python27Packages.hsaudiotag3k: error: - ThrownError - hydra-eval-jobs\nhsaudiotag3k-1.1.3.post1 not supported for interpreter python2.7
python27Packages.hstspreload: error: - ThrownError - hydra-eval-jobs\nhstspreload-2020.6.9 not supported for interpreter python2.7
python27Packages.httpcore: error: - ThrownError - hydra-eval-jobs\nhttpcore-0.12.0 not supported for interpreter python2.7
python27Packages.httpserver: error: - ThrownError - hydra-eval-jobs\nhttpserver-1.1.0 not supported for interpreter python2.7
python27Packages.httptools: error: - ThrownError - hydra-eval-jobs\nhttptools-0.1.1 not supported for interpreter python2.7
python27Packages.httpx: error: - ThrownError - hydra-eval-jobs\nhttpx-0.16.1 not supported for interpreter python2.7
python27Packages.hug: error: - ThrownError - hydra-eval-jobs\nhug-2.6.0 not supported for interpreter python2.7
python27Packages.humanize: error: - ThrownError - hydra-eval-jobs\nhumanize-2.6.0 not supported for interpreter python2.7
python27Packages.hydra-check: error: - ThrownError - hydra-eval-jobs\nhydra-check-1.1.1 not supported for interpreter python2.7
python27Packages.hyperkitty: error: - ThrownError - hydra-eval-jobs\nHyperKitty-1.3.3 not supported for interpreter python2.7
python27Packages.hyppo: error: - ThrownError - hydra-eval-jobs\nhyppo-0.1.3 not supported for interpreter python2.7
python27Packages.ibis: error: - ThrownError - hydra-eval-jobs\nibis-1.6.0 not supported for interpreter python2.7
python27Packages.ibis-framework: error: - ThrownError - hydra-eval-jobs\nibis-framework-1.3.0 not supported for interpreter python2.7
python27Packages.ics: error: - ThrownError - hydra-eval-jobs\nics-0.7 not supported for interpreter python2.7
python27Packages.ihatemoney: error: - ThrownError - hydra-eval-jobs\nihatemoney-4.2 not supported for interpreter python2.7
python27Packages.imagecodecs-lite: error: - ThrownError - hydra-eval-jobs\nimagecodecs-lite not supported for interpreter python2.7
python27Packages.imageio: error: - ThrownError - hydra-eval-jobs\nimageio-2.9.0 not supported for interpreter python2.7
python27Packages.imageio-ffmpeg: error: - ThrownError - hydra-eval-jobs\nimageio-ffmpeg-0.4.2 not supported for interpreter python2.7
python27Packages.img2pdf: error: - ThrownError - hydra-eval-jobs\nimg2pdf-0.4.0 not supported for interpreter python2.7
python27Packages.immutables: error: - ThrownError - hydra-eval-jobs\nimmutables-0.14 not supported for interpreter python2.7
python27Packages.inflect: error: - ThrownError - hydra-eval-jobs\ninflect-4.1.0 not supported for interpreter python2.7
python27Packages.inflection: error: - ThrownError - hydra-eval-jobs\ninflection-0.5.1 not supported for interpreter python2.7
python27Packages.influxdb-client: error: - ThrownError - hydra-eval-jobs\ninfluxdb-client-1.8.0 not supported for interpreter python2.7
python27Packages.intake: error: - ThrownError - hydra-eval-jobs\nintake-0.6.0 not supported for interpreter python2.7
python27Packages.ipdb: error: - ThrownError - hydra-eval-jobs\nipdb-0.13.4 not supported for interpreter python2.7
python27Packages.ipfsapi: error: - ThrownError - hydra-eval-jobs\nipfsapi-0.4.2.post1 not supported for interpreter python2.7
python27Packages.ipydatawidgets: error: - ThrownError - hydra-eval-jobs\nipydatawidgets-4.1.0 not supported for interpreter python2.7
python27Packages.ipyparallel: error: - ThrownError - hydra-eval-jobs\nipyparallel-6.3.0 not supported for interpreter python2.7
python27Packages.ipyvue: error: - ThrownError - hydra-eval-jobs\nipyvue-1.4.1 not supported for interpreter python2.7
python27Packages.irc: error: - ThrownError - hydra-eval-jobs\nirc-19.0.1 not supported for interpreter python2.7
python27Packages.ircrobots: error: - ThrownError - hydra-eval-jobs\nircrobots-0.3.5 not supported for interpreter python2.7
python27Packages.ircstates: error: - ThrownError - hydra-eval-jobs\nircstates-0.11.5 not supported for interpreter python2.7
python27Packages.irctokens: error: - ThrownError - hydra-eval-jobs\nirctokens-2.0.0 not supported for interpreter python2.7
python27Packages.islpy: error: - ThrownError - hydra-eval-jobs\nislpy-2020.2.2 not supported for interpreter python2.7
python27Packages.itemadapter: error: - ThrownError - hydra-eval-jobs\nitemadapter-0.2.0 not supported for interpreter python2.7
python27Packages.itemloaders: error: - ThrownError - hydra-eval-jobs\nitemloaders-1.0.3 not supported for interpreter python2.7
python27Packages.janus: error: - ThrownError - hydra-eval-jobs\njanus-0.5.0 not supported for interpreter python2.7
python27Packages.jaraco_classes: error: - ThrownError - hydra-eval-jobs\njaraco.classes-3.1.0 not supported for interpreter python2.7
python27Packages.javaobj-py3: error: - ThrownError - hydra-eval-jobs\njavaobj-py3-0.4.1 not supported for interpreter python2.7
python27Packages.jc: error: - ThrownError - hydra-eval-jobs\njc-1.13.4 not supported for interpreter python2.7
python27Packages.jeepney: error: - ThrownError - hydra-eval-jobs\njeepney-0.4.3 not supported for interpreter python2.7
python27Packages.jellyfin-apiclient-python: error: - ThrownError - hydra-eval-jobs\njellyfin-apiclient-python-1.6.1 not supported for interpreter python2.7
python27Packages.jellyfish: error: - ThrownError - hydra-eval-jobs\njellyfish-0.8.2 not supported for interpreter python2.7
python27Packages.jira: error: - ThrownError - hydra-eval-jobs\njira-2.0.0 not supported for interpreter python2.7
python27Packages.joblib: error: - ThrownError - hydra-eval-jobs\njoblib-0.16.0 not supported for interpreter python2.7
python27Packages.journalwatch: error: - ThrownError - hydra-eval-jobs\njournalwatch-1.1.0 not supported for interpreter python2.7
python27Packages.jupyter-repo2docker: error: - ThrownError - hydra-eval-jobs\njupyter-repo2docker-0.11.0 not supported for interpreter python2.7
python27Packages.jupyter-sphinx: error: - ThrownError - hydra-eval-jobs\njupyter-sphinx-0.2.4 not supported for interpreter python2.7
python27Packages.jupyter-telemetry: error: - ThrownError - hydra-eval-jobs\njupyter_telemetry-0.1.0 not supported for interpreter python2.7
python27Packages.jupyterhub: error: - ThrownError - hydra-eval-jobs\njupyterhub-1.1.0 not supported for interpreter python2.7
python27Packages.jupyterhub-tmpauthenticator: error: - ThrownError - hydra-eval-jobs\njupyterhub-tmpauthenticator-0.6 not supported for interpreter python2.7
python27Packages.jupyterlab: error: - ThrownError - hydra-eval-jobs\njupyterlab-2.2.9 not supported for interpreter python2.7
python27Packages.jupyterlab-git: error: - ThrownError - hydra-eval-jobs\njupyterlab_git-0.23.1 not supported for interpreter python2.7
python27Packages.jupyterlab_launcher: error: - ThrownError - hydra-eval-jobs\njupyterlab_launcher-0.13.1 not supported for interpreter python2.7
python27Packages.jupyterlab_server: error: - ThrownError - hydra-eval-jobs\njupyterlab_server-1.2.0 not supported for interpreter python2.7
python27Packages.keyrings-alt: error: - ThrownError - hydra-eval-jobs\nkeyrings.alt-3.4.0 not supported for interpreter python2.7
python27Packages.kicad: error: - ThrownError - hydra-eval-jobs\nkicad-base not supported for interpreter python2.7
python27Packages.lammps-cython: error: - ThrownError - hydra-eval-jobs\nlammps-cython-0.5.7 not supported for interpreter python2.7
python27Packages.langcodes: error: - ThrownError - hydra-eval-jobs\nlangcodes-2.1.0 not supported for interpreter python2.7
python27Packages.lazr-restfulclient: error: - ThrownError - hydra-eval-jobs\nlazr.restfulclient-0.14.3 not supported for interpreter python2.7
python27Packages.lazr-uri: error: - ThrownError - hydra-eval-jobs\nlazr.uri-1.0.5 not supported for interpreter python2.7
python27Packages.libarcus: error: - ThrownError - hydra-eval-jobs\nlibarcus-4.7.1 not supported for interpreter python2.7
python27Packages.libcst: error: - ThrownError - hydra-eval-jobs\nlibcst-0.3.13 not supported for interpreter python2.7
python27Packages.libevdev: error: - ThrownError - hydra-eval-jobs\nlibevdev-0.9 not supported for interpreter python2.7
python27Packages.libgpiod: error: - ThrownError - hydra-eval-jobs\nlibgpiod not supported for interpreter python2.7
python27Packages.liblarch: error: - ThrownError - hydra-eval-jobs\nliblarch-3.0.1 not supported for interpreter python2.7
python27Packages.libsavitar: error: - ThrownError - hydra-eval-jobs\nlibsavitar-4.7.1 not supported for interpreter python2.7
python27Packages.libversion: error: - ThrownError - hydra-eval-jobs\nlibversion-1.2.1 not supported for interpreter python2.7
python27Packages.lightparam: error: - ThrownError - hydra-eval-jobs\nlightparam-0.4.6 not supported for interpreter python2.7
python27Packages.limnoria: error: - ThrownError - hydra-eval-jobs\nlimnoria-2020.10.10 not supported for interpreter python2.7
python27Packages.lirc: error: - ThrownError - hydra-eval-jobs\nlirc-0.10.1 not supported for interpreter python2.7
python27Packages.livelossplot: error: - ThrownError - hydra-eval-jobs\nlivelossplot-0.5.0 not supported for interpreter python2.7
python27Packages.llvmlite: error: - ThrownError - hydra-eval-jobs\nllvmlite-0.34.0 not supported for interpreter python2.7
python27Packages.lmtpd: error: - ThrownError - hydra-eval-jobs\nlmtpd-6.2.0 not supported for interpreter python2.7
python27Packages.logilab_common: error: - ThrownError - hydra-eval-jobs\nlogilab-common-1.6.1 not supported for interpreter python2.7
python27Packages.loguru: error: - ThrownError - hydra-eval-jobs\nloguru-0.5.3 not supported for interpreter python2.7
python27Packages.ludios_wpull: error: - ThrownError - hydra-eval-jobs\nludios_wpull-3.0.7 not supported for interpreter python2.7
python27Packages.luftdaten: error: - ThrownError - hydra-eval-jobs\nluftdaten-0.6.4 not supported for interpreter python2.7
python27Packages.macropy: error: - ThrownError - hydra-eval-jobs\nmacropy-1.1.0b2 not supported for interpreter python2.7
python27Packages.maestral: error: - ThrownError - hydra-eval-jobs\nmaestral-1.2.1 not supported for interpreter python2.7
python27Packages.mailman: error: - ThrownError - hydra-eval-jobs\nmailman-3.3.1 not supported for interpreter python2.7
python27Packages.mailman-web: error: - ThrownError - hydra-eval-jobs\nmailman-web-unstable-2019-09-29 not supported for interpreter python2.7
python27Packages.mailmanclient: error: - ThrownError - hydra-eval-jobs\nmailmanclient-3.3.1 not supported for interpreter python2.7
python27Packages.manuel: error: - ThrownError - hydra-eval-jobs\nmanuel-1.10.1 not supported for interpreter python2.7
python27Packages.marshmallow: error: - ThrownError - hydra-eval-jobs\nmarshmallow-3.7.1 not supported for interpreter python2.7
python27Packages.matchpy: error: - ThrownError - hydra-eval-jobs\nmatchpy-0.5.1 not supported for interpreter python2.7
python27Packages.mautrix: error: - ThrownError - hydra-eval-jobs\nmautrix-0.5.8 not supported for interpreter python2.7
python27Packages.mautrix-appservice: error: - ThrownError - hydra-eval-jobs\nmautrix-0.5.8 not supported for interpreter python2.7
python27Packages.maxminddb: error: - ThrownError - hydra-eval-jobs\nmaxminddb-2.0.3 not supported for interpreter python2.7
python27Packages.mayavi: error: - ThrownError - hydra-eval-jobs\nmayavi-4.7.1 not supported for interpreter python2.7
python27Packages.measurement: error: - ThrownError - hydra-eval-jobs\nmeasurement-3.2.0 not supported for interpreter python2.7
python27Packages.mercurial: error: - ThrownError - hydra-eval-jobs\nmercurial not supported for interpreter python2.7
python27Packages.mergedeep: error: - ThrownError - hydra-eval-jobs\nmergedeep-1.3.0 not supported for interpreter python2.7
python27Packages.mesa: error: - ThrownError - hydra-eval-jobs\nmesa-0.8.7 not supported for interpreter python2.7
python27Packages.meson: error: - ThrownError - hydra-eval-jobs\nmeson not supported for interpreter python2.7
python27Packages.mezzanine: error: - ThrownError - hydra-eval-jobs\nDjango-2.2.17 not supported for interpreter python2.7
python27Packages.minidb: error: - ThrownError - hydra-eval-jobs\nminidb-2.0.4 not supported for interpreter python2.7
python27Packages.minio: error: - ThrownError - hydra-eval-jobs\nminio-6.0.0 not supported for interpreter python2.7
python27Packages.mistletoe: error: - ThrownError - hydra-eval-jobs\nmistletoe-0.7.2 not supported for interpreter python2.7
python27Packages.mitmproxy: error: - ThrownError - hydra-eval-jobs\nmitmproxy-5.3.0 not supported for interpreter python2.7
python27Packages.mixpanel: error: - ThrownError - hydra-eval-jobs\nmixpanel-4.5.0 not supported for interpreter python2.7
python27Packages.mlflow: error: - ThrownError - hydra-eval-jobs\nmlflow-1.10.0 not supported for interpreter python2.7
python27Packages.mlrose: error: - ThrownError - hydra-eval-jobs\nmlrose-1.3.0 not supported for interpreter python2.7
python27Packages.mlxtend: error: - ThrownError - hydra-eval-jobs\nmlxtend-0.17.3 not supported for interpreter python2.7
python27Packages.moderngl: error: - ThrownError - hydra-eval-jobs\nmoderngl-5.5.4 not supported for interpreter python2.7
python27Packages.moderngl-window: error: - ThrownError - hydra-eval-jobs\nmoderngl_window-2.1.0 not supported for interpreter python2.7
python27Packages.mongoengine: error: - ThrownError - hydra-eval-jobs\nmongoengine-0.21.0 not supported for interpreter python2.7
python27Packages.monosat: error: - ThrownError - hydra-eval-jobs\nmonosat not supported for interpreter python2.7
python27Packages.monty: error: - ThrownError - hydra-eval-jobs\nmonty-3.0.2 not supported for interpreter python2.7
python27Packages.mortgage: error: - ThrownError - hydra-eval-jobs\nmortgage-1.0.5 not supported for interpreter python2.7
python27Packages.moviepy: error: - ThrownError - hydra-eval-jobs\nmoviepy-1.0.3 not supported for interpreter python2.7
python27Packages.mox3: error: - ThrownError - hydra-eval-jobs\nmox3-1.1.0 not supported for interpreter python2.7
python27Packages.mpv: error: - ThrownError - hydra-eval-jobs\nmpv-0.4.7 not supported for interpreter python2.7
python27Packages.mss: error: - ThrownError - hydra-eval-jobs\nmss-6.1.0 not supported for interpreter python2.7
python27Packages.multidict: error: - ThrownError - hydra-eval-jobs\nmultidict-4.7.6 not supported for interpreter python2.7
python27Packages.munkres: error: - ThrownError - hydra-eval-jobs\nmunkres-1.1.4 not supported for interpreter python2.7
python27Packages.mutag: error: - ThrownError - hydra-eval-jobs\nmutag-0.0.2-2ffa0258ca not supported for interpreter python2.7
python27Packages.mypy: error: - ThrownError - hydra-eval-jobs\nmypy-0.790 not supported for interpreter python2.7
python27Packages.natsort: error: - ThrownError - hydra-eval-jobs\nnatsort-7.0.1 not supported for interpreter python2.7
python27Packages.nbclient: error: - ThrownError - hydra-eval-jobs\nnbclient-0.5.1 not supported for interpreter python2.7
python27Packages.nbconflux: error: - ThrownError - hydra-eval-jobs\nnbconflux-0.7.0 not supported for interpreter python2.7
python27Packages.nbdime: error: - ThrownError - hydra-eval-jobs\nnbdime-2.0.0 not supported for interpreter python2.7
python27Packages.nbsphinx: error: - ThrownError - hydra-eval-jobs\nnbsphinx-0.8.0 not supported for interpreter python2.7
python27Packages.ndtypes: error: - ThrownError - hydra-eval-jobs\nndtypes-unstable-2019-08-01 not supported for interpreter python2.7
python27Packages.nest-asyncio: error: - ThrownError - hydra-eval-jobs\nnest_asyncio-1.4.2 not supported for interpreter python2.7
python27Packages.netdisco: error: - ThrownError - hydra-eval-jobs\nnetdisco-2.8.2 not supported for interpreter python2.7
python27Packages.nibabel: error: - ThrownError - hydra-eval-jobs\nnibabel-3.2.0 not supported for interpreter python2.7
python27Packages.nitime: error: - ThrownError - hydra-eval-jobs\nnitime-0.8.1 not supported for interpreter python2.7
python27Packages.nix-kernel: error: - ThrownError - hydra-eval-jobs\nnix-kernel-unstable-2020-04-26 not supported for interpreter python2.7
python27Packages.nixpkgs: error: - ThrownError - hydra-eval-jobs\nnixpkgs-0.2.4 not supported for interpreter python2.7
python27Packages.nixpkgs-pytools: error: - ThrownError - hydra-eval-jobs\nnixpkgs-pytools-1.3.0 not supported for interpreter python2.7
python27Packages.nmigen: error: - ThrownError - hydra-eval-jobs\nnmigen-unstable-2020-04-02 not supported for interpreter python2.7
python27Packages.nose2: error: - ThrownError - hydra-eval-jobs\nnose2-0.9.2 not supported for interpreter python2.7
python27Packages.nose_warnings_filters: error: - ThrownError - hydra-eval-jobs\nnose_warnings_filters-0.1.5 not supported for interpreter python2.7
python27Packages.notify-py: error: - ThrownError - hydra-eval-jobs\nnotify_py-0.2.4 not supported for interpreter python2.7
python27Packages.nototools: error: - ThrownError - hydra-eval-jobs\nnototools-0.2.13 not supported for interpreter python2.7
python27Packages.nplusone: error: - ThrownError - hydra-eval-jobs\nnplusone-1.0.0 not supported for interpreter python2.7
python27Packages.ntc-templates: error: - ThrownError - hydra-eval-jobs\nntc-templates-1.6.0 not supported for interpreter python2.7
python27Packages.numba: error: - ThrownError - hydra-eval-jobs\nnumba-0.51.2 not supported for interpreter python2.7
python27Packages.numcodecs: error: - ThrownError - hydra-eval-jobs\nnumcodecs-0.7.2 not supported for interpreter python2.7
python27Packages.numericalunits: error: - ThrownError - hydra-eval-jobs\nnumericalunits-1.24 not supported for interpreter python2.7
python27Packages.numpydoc: error: - ThrownError - hydra-eval-jobs\nnumpydoc-1.1.0 not supported for interpreter python2.7
python27Packages.nunavut: error: - ThrownError - hydra-eval-jobs\nnunavut-0.3.9 not supported for interpreter python2.7
python27Packages.nvchecker: error: - ThrownError - hydra-eval-jobs\nnvchecker-2.2 not supported for interpreter python2.7
python27Packages.oauthenticator: error: - ThrownError - hydra-eval-jobs\noauthenticator-0.12.1 not supported for interpreter python2.7
python27Packages.ofxtools: error: - ThrownError - hydra-eval-jobs\nofxtools-0.8.20 not supported for interpreter python2.7
python27Packages.onnx: error: - ThrownError - hydra-eval-jobs\nonnx-1.8.0 not supported for interpreter python2.7
python27Packages.openpaperwork-core: error: - ThrownError - hydra-eval-jobs\nopenpaperwork-core-2.0.1 not supported for interpreter python2.7
python27Packages.openpaperwork-gtk: error: - ThrownError - hydra-eval-jobs\nopenpaperwork-gtk-2.0.1 not supported for interpreter python2.7
python27Packages.openrazer-daemon: error: - ThrownError - hydra-eval-jobs\nopenrazer_daemon-2.8.0 not supported for interpreter python2.7
python27Packages.opentimestamps: error: - ThrownError - hydra-eval-jobs\nopentimestamps-0.4.1 not supported for interpreter python2.7
python27Packages.openwebifpy: error: - ThrownError - hydra-eval-jobs\nopenwebifpy-3.1.1 not supported for interpreter python2.7
python27Packages.openwrt-luci-rpc: error: - ThrownError - hydra-eval-jobs\nopenwrt-luci-rpc not supported for interpreter python2.7
python27Packages.optuna: error: - ThrownError - hydra-eval-jobs\noptuna-0.19.0 not supported for interpreter python2.7
python27Packages.opuslib: error: - ThrownError - hydra-eval-jobs\nopuslib-3.0.3 not supported for interpreter python2.7
python27Packages.ordered-set: error: - ThrownError - hydra-eval-jobs\nordered-set-4.0.2 not supported for interpreter python2.7
python27Packages.outcome: error: - ThrownError - hydra-eval-jobs\noutcome-1.0.1 not supported for interpreter python2.7
python27Packages.pandas-datareader: error: - ThrownError - hydra-eval-jobs\npandas-datareader-0.9.0 not supported for interpreter python2.7
python27Packages.paperwork-backend: error: - ThrownError - hydra-eval-jobs\npaperwork-backend-2.0.1 not supported for interpreter python2.7
python27Packages.paperwork-shell: error: - ThrownError - hydra-eval-jobs\npaperwork-shell-2.0.1 not supported for interpreter python2.7
python27Packages.papis: error: - ThrownError - hydra-eval-jobs\npapis-0.11.1 not supported for interpreter python2.7
python27Packages.parsedatetime: error: - ThrownError - hydra-eval-jobs\nparsedatetime-2.6 not supported for interpreter python2.7
python27Packages.parso: error: - ThrownError - hydra-eval-jobs\nparso-0.8.0 not supported for interpreter python2.7
python27Packages.parsy: error: - ThrownError - hydra-eval-jobs\nparsy-1.3.0 not supported for interpreter python2.7
python27Packages.partd: error: - ThrownError - hydra-eval-jobs\npartd-1.1.0 not supported for interpreter python2.7
python27Packages.patator: error: - ThrownError - hydra-eval-jobs\npatator-0.7 not supported for interpreter python2.7
python27Packages.pc-ble-driver-py: error: - ThrownError - hydra-eval-jobs\npc-ble-driver-py-0.14.2 not supported for interpreter python2.7
python27Packages.pdfminer: error: - ThrownError - hydra-eval-jobs\npdfminer_six-20201018 not supported for interpreter python2.7
python27Packages.pdoc3: error: - ThrownError - hydra-eval-jobs\npdoc3-0.9.1 not supported for interpreter python2.7
python27Packages.pelican: error: - ThrownError - hydra-eval-jobs\npelican-4.5.0 not supported for interpreter python2.7
python27Packages.perfplot: error: - ThrownError - hydra-eval-jobs\nperfplot-0.8.4 not supported for interpreter python2.7
python27Packages.pg8000: error: - ThrownError - hydra-eval-jobs\npg8000-1.16.6 not supported for interpreter python2.7
python27Packages.pgcli: error: - ThrownError - hydra-eval-jobs\npgcli-3.0.0 not supported for interpreter python2.7
python27Packages.pglast: error: - ThrownError - hydra-eval-jobs\npglast-1.12 not supported for interpreter python2.7
python27Packages.phe: error: - ThrownError - hydra-eval-jobs\nphe-1.4.0 not supported for interpreter python2.7
python27Packages.phik: error: - ThrownError - hydra-eval-jobs\nphik-0.10.0 not supported for interpreter python2.7
python27Packages.piccata: error: - ThrownError - hydra-eval-jobs\npiccata-2.0.0 not supported for interpreter python2.7
python27Packages.pikepdf: error: - ThrownError - hydra-eval-jobs\npikepdf-1.18.0 not supported for interpreter python2.7
python27Packages.pint: error: - ThrownError - hydra-eval-jobs\npint-0.14 not supported for interpreter python2.7
python27Packages.pipdate: error: - ThrownError - hydra-eval-jobs\npipdate-0.5.2 not supported for interpreter python2.7
python27Packages.pipx: error: - ThrownError - hydra-eval-jobs\npipx-0.15.5.1 not supported for interpreter python2.7
python27Packages.pkuseg: error: - ThrownError - hydra-eval-jobs\npkuseg-0.0.25 not supported for interpreter python2.7
python27Packages.pkutils: error: - ThrownError - hydra-eval-jobs\npkutils-1.1.1 not supported for interpreter python2.7
python27Packages.plexapi: error: - ThrownError - hydra-eval-jobs\nPlexAPI-4.1.2 not supported for interpreter python2.7
python27Packages.plexauth: error: - ThrownError - hydra-eval-jobs\nplexauth-0.0.5 not supported for interpreter python2.7
python27Packages.plexwebsocket: error: - ThrownError - hydra-eval-jobs\nplexwebsocket-0.0.12 not supported for interpreter python2.7
python27Packages.poetry: error: - ThrownError - hydra-eval-jobs\npoetry-1.1.4 not supported for interpreter python2.7
python27Packages.poezio: error: - ThrownError - hydra-eval-jobs\npoezio-0.13.1 not supported for interpreter python2.7
python27Packages.pooch: error: - ThrownError - hydra-eval-jobs\npooch-1.0.0 not supported for interpreter python2.7
python27Packages.poster3: error: - ThrownError - hydra-eval-jobs\nposter3-0.8.1 not supported for interpreter python2.7
python27Packages.postorius: error: - ThrownError - hydra-eval-jobs\npostorius not supported for interpreter python2.7
python27Packages.pproxy: error: - ThrownError - hydra-eval-jobs\npproxy-2.3.2 not supported for interpreter python2.7
python27Packages.ppscore: error: - ThrownError - hydra-eval-jobs\nppscore-1.1.1 not supported for interpreter python2.7
python27Packages.pq: error: - ThrownError - hydra-eval-jobs\npq-1.9.0 not supported for interpreter python2.7
python27Packages.prawcore: error: - ThrownError - hydra-eval-jobs\nprawcore-1.5.0 not supported for interpreter python2.7
python27Packages.pre-commit: error: - ThrownError - hydra-eval-jobs\npre-commit-2.7.1 not supported for interpreter python2.7
python27Packages.precis-i18n: error: - ThrownError - hydra-eval-jobs\nprecis-i18n-1.0.0 not supported for interpreter python2.7
python27Packages.premailer: error: - ThrownError - hydra-eval-jobs\npremailer-3.7.0 not supported for interpreter python2.7
python27Packages.proto-plus: error: - ThrownError - hydra-eval-jobs\nproto-plus-1.11.0 not supported for interpreter python2.7
python27Packages.psautohint: error: - ThrownError - hydra-eval-jobs\npsautohint-2.1.2 not supported for interpreter python2.7
python27Packages.ptpython: error: - ThrownError - hydra-eval-jobs\nptpython-3.0.7 not supported for interpreter python2.7
python27Packages.pure-eval: error: - ThrownError - hydra-eval-jobs\npure_eval-0.1.0 not supported for interpreter python2.7
python27Packages.pure-python-adb: error: - ThrownError - hydra-eval-jobs\npure-python-adb-0.3.0.dev0 not supported for interpreter python2.7
python27Packages.pushover-complete: error: - ThrownError - hydra-eval-jobs\npushover-complete-1.1.1 not supported for interpreter python2.7
python27Packages.pvlib: error: - ThrownError - hydra-eval-jobs\npvlib-0.7.2 not supported for interpreter python2.7
python27Packages.py-multibase: error: - ThrownError - hydra-eval-jobs\npy-multibase-1.0.3 not supported for interpreter python2.7
python27Packages.py-multihash: error: - ThrownError - hydra-eval-jobs\npy-multihash-1.0.0 not supported for interpreter python2.7
python27Packages.py-sonic: error: - ThrownError - hydra-eval-jobs\npy-sonic-0.7.7 not supported for interpreter python2.7
python27Packages.py3exiv2: error: - ThrownError - hydra-eval-jobs\npy3exiv2-0.8.0 not supported for interpreter python2.7
python27Packages.pyads: error: - ThrownError - hydra-eval-jobs\npyads-3.2.2 not supported for interpreter python2.7
python27Packages.pyaftership: error: - ThrownError - hydra-eval-jobs\npyaftership-0.1.2 not supported for interpreter python2.7
python27Packages.pyairvisual: error: - ThrownError - hydra-eval-jobs\npyairvisual-5.0.4 not supported for interpreter python2.7
python27Packages.pyarrow: error: - ThrownError - hydra-eval-jobs\npyarrow-2.0.0 not supported for interpreter python2.7
python27Packages.pyatmo: error: - ThrownError - hydra-eval-jobs\npyatmo-4.2.0 not supported for interpreter python2.7
python27Packages.pyatspi: error: - ThrownError - hydra-eval-jobs\npyatspi-2.38.0 not supported for interpreter python2.7
python27Packages.pyaxmlparser: error: - ThrownError - hydra-eval-jobs\npyaxmlparser-0.3.24 not supported for interpreter python2.7
python27Packages.pybase64: error: - ThrownError - hydra-eval-jobs\npybase64-1.0.2 not supported for interpreter python2.7
python27Packages.pycangjie: error: - ThrownError - hydra-eval-jobs\npycangjie not supported for interpreter python2.7
python27Packages.pycaption: error: - ThrownError - hydra-eval-jobs\npycaption-1.0.1 not supported for interpreter python2.7
python27Packages.pycategories: error: - ThrownError - hydra-eval-jobs\npycategories-1.2.0 not supported for interpreter python2.7
python27Packages.pycm: error: - ThrownError - hydra-eval-jobs\npycm-2.5 not supported for interpreter python2.7
python27Packages.pycognito: error: - ThrownError - hydra-eval-jobs\npycognito-0.1.4 not supported for interpreter python2.7
python27Packages.pycurl: error: - ThrownError - hydra-eval-jobs\npycurl-7.43.0.6 not supported for interpreter python2.7
python27Packages.pydantic: error: - ThrownError - hydra-eval-jobs\npydantic-1.5.1 not supported for interpreter python2.7
python27Packages.pydicom: error: - ThrownError - hydra-eval-jobs\npydicom-2.0.0 not supported for interpreter python2.7
python27Packages.pydsdl: error: - ThrownError - hydra-eval-jobs\npydsdl-1.4.2 not supported for interpreter python2.7
python27Packages.pyenchant: error: - ThrownError - hydra-eval-jobs\npyenchant-3.1.1 not supported for interpreter python2.7
python27Packages.pyexcel: error: - ThrownError - hydra-eval-jobs\npyexcel-0.6.6 not supported for interpreter python2.7
python27Packages.pyexcel-io: error: - ThrownError - hydra-eval-jobs\npyexcel-io-0.6.4 not supported for interpreter python2.7
python27Packages.pyfakefs: error: - ThrownError - hydra-eval-jobs\npyfakefs-4.1.0 not supported for interpreter python2.7
python27Packages.pyfritzhome: error: - ThrownError - hydra-eval-jobs\npyfritzhome-0.4.2 not supported for interpreter python2.7
python27Packages.pyftdi: error: - ThrownError - hydra-eval-jobs\npyftdi-0.51.2 not supported for interpreter python2.7
python27Packages.pygbm: error: - ThrownError - hydra-eval-jobs\npygbm-0.1.0 not supported for interpreter python2.7
python27Packages.pygit2: error: - ThrownError - hydra-eval-jobs\npygit2-1.3.0 not supported for interpreter python2.7
python27Packages.pygls: error: - ThrownError - hydra-eval-jobs\npygls-0.9.1 not supported for interpreter python2.7
python27Packages.pygments-better-html: error: - ThrownError - hydra-eval-jobs\npygments_better_html-0.1.4 not supported for interpreter python2.7
python27Packages.pygmt: error: - ThrownError - hydra-eval-jobs\npygmt-0.2.0 not supported for interpreter python2.7
python27Packages.pygobject3: error: - ThrownError - hydra-eval-jobs\npygobject-3.38.0 not supported for interpreter python2.7
python27Packages.pygogo: error: - ThrownError - hydra-eval-jobs\npygogo-0.13.2 not supported for interpreter python2.7
python27Packages.pygraphviz: error: - ThrownError - hydra-eval-jobs\npygraphviz-1.6 not supported for interpreter python2.7
python27Packages.pygreat: error: - ThrownError - hydra-eval-jobs\npygreat-2019.5.1.dev0 not supported for interpreter python2.7
python27Packages.pyhaversion: error: - ThrownError - hydra-eval-jobs\npyhaversion-3.3.0 not supported for interpreter python2.7
python27Packages.pyhcl: error: - ThrownError - hydra-eval-jobs\npyhcl-0.4.4 not supported for interpreter python2.7
python27Packages.pyhomematic: error: - ThrownError - hydra-eval-jobs\npyhomematic-0.1.70 not supported for interpreter python2.7
python27Packages.pyhs100: error: - ThrownError - hydra-eval-jobs\npyHS100-0.3.5.2 not supported for interpreter python2.7
python27Packages.pyipp: error: - ThrownError - hydra-eval-jobs\npyipp-0.11.0 not supported for interpreter python2.7
python27Packages.pylast: error: - ThrownError - hydra-eval-jobs\npylast-4.0.0 not supported for interpreter python2.7
python27Packages.pylibgen: error: - ThrownError - hydra-eval-jobs\npylibgen is unmaintained upstreamed, and removed from nixpkgs
python27Packages.pylint-celery: error: - ThrownError - hydra-eval-jobs\npylint-celery-0.3 not supported for interpreter python2.7
python27Packages.pylint-django: error: - ThrownError - hydra-eval-jobs\npylint-django-2.3.0 not supported for interpreter python2.7
python27Packages.pylint-flask: error: - ThrownError - hydra-eval-jobs\npylint-flask-0.6 not supported for interpreter python2.7
python27Packages.pylint-plugin-utils: error: - ThrownError - hydra-eval-jobs\npylint-plugin-utils-0.6 not supported for interpreter python2.7
python27Packages.pyls-black: error: - ThrownError - hydra-eval-jobs\npyls-black-0.4.6 not supported for interpreter python2.7
python27Packages.pymatgen-lammps: error: - ThrownError - hydra-eval-jobs\npymatgen-lammps-0.4.5 not supported for interpreter python2.7
python27Packages.pymc3: error: - ThrownError - hydra-eval-jobs\npymc3-3.9.3 not supported for interpreter python2.7
python27Packages.pymetar: error: - ThrownError - hydra-eval-jobs\npymetar-1.1 not supported for interpreter python2.7
python27Packages.pymssql: error: - ThrownError - hydra-eval-jobs\npymssql has been abandoned upstream.
python27Packages.pymumble: error: - ThrownError - hydra-eval-jobs\npymumble-0.3.1 not supported for interpreter python2.7
python27Packages.pynanoleaf: error: - ThrownError - hydra-eval-jobs\npynanoleaf-0.0.5 not supported for interpreter python2.7
python27Packages.pynvml: error: - ThrownError - hydra-eval-jobs\npynvml-8.0.4 not supported for interpreter python2.7
python27Packages.pyobjc: error: - ThrownError - hydra-eval-jobs\npyobjc can only be built on Mac OS
python27Packages.pyocr: error: - ThrownError - hydra-eval-jobs\npyocr-0.7.2 not supported for interpreter python2.7
python27Packages.pyomo: error: - ThrownError - hydra-eval-jobs\npyomo-5.6.1 not supported for interpreter python2.7
python27Packages.pyosmium: error: - ThrownError - hydra-eval-jobs\npyosmium-3.0.1 not supported for interpreter python2.7
python27Packages.pyotp: error: - ThrownError - hydra-eval-jobs\npyotp-2.4.1 not supported for interpreter python2.7
python27Packages.pyowm: error: - ThrownError - hydra-eval-jobs\npyowm-3.1.1 not supported for interpreter python2.7
python27Packages.pypillowfight: error: - ThrownError - hydra-eval-jobs\npypillowfight-0.3.0 not supported for interpreter python2.7
python27Packages.pyproj: error: - ThrownError - hydra-eval-jobs\npyproj-2.6.0 not supported for interpreter python2.7
python27Packages.pypubsub: error: - ThrownError - hydra-eval-jobs\npypubsub-4.0.3 not supported for interpreter python2.7
python27Packages.pysaml2: error: - ThrownError - hydra-eval-jobs\npysaml2-5.0.0 not supported for interpreter python2.7
python27Packages.pyserial-asyncio: error: - ThrownError - hydra-eval-jobs\npyserial-asyncio-0.4 not supported for interpreter python2.7
python27Packages.pysideShiboken: error: - ThrownError - hydra-eval-jobs\npyside-shiboken-1.2.4 not supported for interpreter python2.7
python27Packages.pysonos: error: - ThrownError - hydra-eval-jobs\npysonos-0.0.35 not supported for interpreter python2.7
python27Packages.pyspice: error: - ThrownError - hydra-eval-jobs\nPySpice-1.4.3 not supported for interpreter python2.7
python27Packages.pyspinel: error: - ThrownError - hydra-eval-jobs\npyspinel-unstable-2020-06-19 not supported for interpreter python2.7
python27Packages.pysqueezebox: error: - ThrownError - hydra-eval-jobs\npysqueezebox-0.4.0 not supported for interpreter python2.7
python27Packages.pystemd: error: - ThrownError - hydra-eval-jobs\npystemd-0.8.0 not supported for interpreter python2.7
python27Packages.pytest-asyncio: error: - ThrownError - hydra-eval-jobs\npytest-asyncio-0.14.0 not supported for interpreter python2.7
python27Packages.pytest-doctestplus: error: - ThrownError - hydra-eval-jobs\npytest-doctestplus-0.8.0 not supported for interpreter python2.7
python27Packages.pytest-flakes: error: - ThrownError - hydra-eval-jobs\npytest-flakes-4.0.2 not supported for interpreter python2.7
python27Packages.pytest-flask: error: - ThrownError - hydra-eval-jobs\npytest-flask-1.0.0 not supported for interpreter python2.7
python27Packages.pytest-html: error: - ThrownError - hydra-eval-jobs\npytest-html-2.1.1 not supported for interpreter python2.7
python27Packages.pytest-openfiles: error: - ThrownError - hydra-eval-jobs\npytest-openfiles-0.5.0 not supported for interpreter python2.7
python27Packages.pytest-pylint: error: - ThrownError - hydra-eval-jobs\npytest-pylint-0.18.0 not supported for interpreter python2.7
python27Packages.pytest-random-order: error: - ThrownError - hydra-eval-jobs\npytest-random-order-1.0.4 not supported for interpreter python2.7
python27Packages.pytest-randomly: error: - ThrownError - hydra-eval-jobs\npytest-randomly-3.4.1 not supported for interpreter python2.7
python27Packages.pytest-rerunfailures: error: - ThrownError - hydra-eval-jobs\npytest-rerunfailures-9.1.1 not supported for interpreter python2.7
python27Packages.pytest-testmon: error: - ThrownError - hydra-eval-jobs\npytest-testmon-1.0.3 not supported for interpreter python2.7
python27Packages.pytest-tornasync: error: - ThrownError - hydra-eval-jobs\npytest-tornasync-0.6.0.post2 not supported for interpreter python2.7
python27Packages.pytest-trio: error: - ThrownError - hydra-eval-jobs\npytest-trio-0.6.0 not supported for interpreter python2.7
python27Packages.pytest-xvfb: error: - ThrownError - hydra-eval-jobs\npytest-xvfb-2.0.0 not supported for interpreter python2.7
python27Packages.pytest_5: error: - ThrownError - hydra-eval-jobs\npytest-5.4.3 not supported for interpreter python2.7
python27Packages.pytest_6: error: - ThrownError - hydra-eval-jobs\npytest-6.1.2 not supported for interpreter python2.7
python27Packages.pytest_xdist_2: error: - ThrownError - hydra-eval-jobs\npytest-xdist-2.1.0 not supported for interpreter python2.7
python27Packages.python-didl-lite: error: - ThrownError - hydra-eval-jobs\npython-didl-lite-1.2.5 not supported for interpreter python2.7
python27Packages.python-doi: error: - ThrownError - hydra-eval-jobs\npython-doi-0.1.1 not supported for interpreter python2.7
python27Packages.python-gitlab: error: - ThrownError - hydra-eval-jobs\npython-gitlab-2.5.0 not supported for interpreter python2.7
python27Packages.python-igraph: error: - ThrownError - hydra-eval-jobs\npython-igraph-0.8.3 not supported for interpreter python2.7
python27Packages.python-json-logger: error: - ThrownError - hydra-eval-jobs\npython-json-logger-2.0.1 not supported for interpreter python2.7
python27Packages.python-markdown-math: error: - ThrownError - hydra-eval-jobs\npython-markdown-math-0.7 not supported for interpreter python2.7
python27Packages.python-mpv-jsonipc: error: - ThrownError - hydra-eval-jobs\npython-mpv-jsonipc-1.1.11 not supported for interpreter python2.7
python27Packages.python-rapidjson: error: - ThrownError - hydra-eval-jobs\npython-rapidjson-0.9.3 not supported for interpreter python2.7
python27Packages.python-rtmidi: error: - ThrownError - hydra-eval-jobs\npython-rtmidi-1.4.6 not supported for interpreter python2.7
python27Packages.python-telegram-bot: error: - ThrownError - hydra-eval-jobs\npython-telegram-bot-12.8 not supported for interpreter python2.7
python27Packages.python-toolbox: error: - ThrownError - hydra-eval-jobs\npython_toolbox-1.0.10 not supported for interpreter python2.7
python27Packages.python3-openid: error: - ThrownError - hydra-eval-jobs\npython3-openid-3.2.0 not supported for interpreter python2.7
python27Packages.python_openzwave: error: - ThrownError - hydra-eval-jobs\npython_openzwave-0.4.19 not supported for interpreter python2.7
python27Packages.pythondialog: error: - ThrownError - hydra-eval-jobs\npythondialog-3.5.1 not supported for interpreter python2.7
python27Packages.pythonix: error: - ThrownError - hydra-eval-jobs\npythonix-0.1.6 not supported for interpreter python2.7
python27Packages.pytools: error: - ThrownError - hydra-eval-jobs\npytools-2020.4.3 not supported for interpreter python2.7
python27Packages.pytorch: error: - ThrownError - hydra-eval-jobs\npytorch-1.7.0 not supported for interpreter python2.7
python27Packages.pytorch-bin: error: - ThrownError - hydra-eval-jobs\npytorch-1.7.0 not supported for interpreter python2.7
python27Packages.pytorch-lightning: error: - ThrownError - hydra-eval-jobs\npytorch-lightning-0.8.5 not supported for interpreter python2.7
python27Packages.pytorch-metric-learning: error: - ThrownError - hydra-eval-jobs\npytorch-metric-learning-0.9.94 not supported for interpreter python2.7
python27Packages.pytorchWithCuda: error: - ThrownError - hydra-eval-jobs\npytorch-1.7.0 not supported for interpreter python2.7
python27Packages.pytorchWithoutCuda: error: - ThrownError - hydra-eval-jobs\npytorch-1.7.0 not supported for interpreter python2.7
python27Packages.pytrends: error: - ThrownError - hydra-eval-jobs\npytrends-4.7.3 not supported for interpreter python2.7
python27Packages.pyuavcan: error: - ThrownError - hydra-eval-jobs\npyuavcan-1.1.0.dev1 not supported for interpreter python2.7
python27Packages.pyupdate: error: - ThrownError - hydra-eval-jobs\npyupdate-1.4.0 not supported for interpreter python2.7
python27Packages.pyvcd: error: - ThrownError - hydra-eval-jobs\npyvcd-0.2.3 not supported for interpreter python2.7
python27Packages.pywal: error: - ThrownError - hydra-eval-jobs\npywal-3.3.0 not supported for interpreter python2.7
python27Packages.pywavelets: error: - ThrownError - hydra-eval-jobs\nPyWavelets-1.1.1 not supported for interpreter python2.7
python27Packages.pywebview: error: - ThrownError - hydra-eval-jobs\npywebview-3.3.1 not supported for interpreter python2.7
python27Packages.pywick: error: - ThrownError - hydra-eval-jobs\npywick-0.5.6 not supported for interpreter python2.7
python27Packages.pyx: error: - ThrownError - hydra-eval-jobs\npyx-0.15 not supported for interpreter python2.7
python27Packages.pyxl3: error: - ThrownError - hydra-eval-jobs\npyxl3-1.4 not supported for interpreter python2.7
python27Packages.pyxnat: error: - ThrownError - hydra-eval-jobs\npyxnat-1.3 not supported for interpreter python2.7
python27Packages.qasm2image: error: - ThrownError - hydra-eval-jobs\nqasm2image-0.8.0 not supported for interpreter python2.7
python27Packages.qimage2ndarray: error: - ThrownError - hydra-eval-jobs\nqimage2ndarray-1.8.3 not supported for interpreter python2.7
python27Packages.qiskit: error: - ThrownError - hydra-eval-jobs\nqiskit-0.20.0 not supported for interpreter python2.7
python27Packages.qiskit-aer: error: - ThrownError - hydra-eval-jobs\nqiskit-aer-0.6.1 not supported for interpreter python2.7
python27Packages.qiskit-aqua: error: - ThrownError - hydra-eval-jobs\nqiskit-aqua-0.7.5 not supported for interpreter python2.7
python27Packages.qiskit-ibmq-provider: error: - ThrownError - hydra-eval-jobs\nqiskit-ibmq-provider-0.8.0 not supported for interpreter python2.7
python27Packages.qiskit-ignis: error: - ThrownError - hydra-eval-jobs\nqiskit-ignis-0.4.0 not supported for interpreter python2.7
python27Packages.qiskit-terra: error: - ThrownError - hydra-eval-jobs\nqiskit-terra-0.15.1 not supported for interpreter python2.7
python27Packages.qreactor: error: - ThrownError - hydra-eval-jobs\nqreactor-unstable-2018-09-29 not supported for interpreter python2.7
python27Packages.quamash: error: - ThrownError - hydra-eval-jobs\nquamash-0.6.1 not supported for interpreter python2.7
python27Packages.quandl: error: - ThrownError - hydra-eval-jobs\nquandl-3.5.0 not supported for interpreter python2.7
python27Packages.querystring_parser: error: - ThrownError - hydra-eval-jobs\nquerystring_parser-1.2.4 not supported for interpreter python2.7
python27Packages.rarfile: error: - ThrownError - hydra-eval-jobs\nrarfile-4.0 not supported for interpreter python2.7
python27Packages.rbtools: error: - ThrownError - hydra-eval-jobs\nrbtools-1.0.2 not supported for interpreter python2.7
python27Packages.requirements-detector: error: - ThrownError - hydra-eval-jobs\nrequirements-detector-0.6 not supported for interpreter python2.7
python27Packages.retworkx: error: - ThrownError - hydra-eval-jobs\nretworkx not supported for interpreter python2.7
python27Packages.ripser: error: - ThrownError - hydra-eval-jobs\nripser-0.5.4 not supported for interpreter python2.7
python27Packages.rising: error: - ThrownError - hydra-eval-jobs\nrising-0.2.0post0 not supported for interpreter python2.7
python27Packages.rivet: error: - ThrownError - hydra-eval-jobs\nrivet not supported for interpreter python2.7
python27Packages.rl-coach: error: - ThrownError - hydra-eval-jobs\nrl-coach-1.0.1 not supported for interpreter python2.7
python27Packages.roboschool: error: - ThrownError - hydra-eval-jobs\nroboschool-1.0.39 not supported for interpreter python2.7
python27Packages.roku: error: - ThrownError - hydra-eval-jobs\nroku-4.1 not supported for interpreter python2.7
python27Packages.rpm: error: - ThrownError - hydra-eval-jobs\nrpm not supported for interpreter python2.7
python27Packages.rq: error: - ThrownError - hydra-eval-jobs\nrq-1.5.2 not supported for interpreter python2.7
python27Packages.rtmixer: error: - ThrownError - hydra-eval-jobs\nrtmixer-0.1.1 not supported for interpreter python2.7
python27Packages.rubymarshal: error: - ThrownError - hydra-eval-jobs\nrubymarshal-1.2.7 not supported for interpreter python2.7
python27Packages.rx: error: - ThrownError - hydra-eval-jobs\nrx-3.1.0 not supported for interpreter python2.7
python27Packages.sacn: error: - ThrownError - hydra-eval-jobs\nsacn-1.4.6 not supported for interpreter python2.7
python27Packages.samsungtvws: error: - ThrownError - hydra-eval-jobs\nsamsungtvws-1.5.3 not supported for interpreter python2.7
python27Packages.scikit-bio: error: - ThrownError - hydra-eval-jobs\nscikit-bio-0.5.6 not supported for interpreter python2.7
python27Packages.scikit-optimize: error: - ThrownError - hydra-eval-jobs\nscikit-optimize-0.8.1 not supported for interpreter python2.7
python27Packages.scikit-tda: error: - ThrownError - hydra-eval-jobs\nscikit-tda-0.0.4 not supported for interpreter python2.7
python27Packages.scikits-odes: error: - ThrownError - hydra-eval-jobs\nscikits.odes-2.6.1 not supported for interpreter python2.7
python27Packages.scipy_1_3: error: - ThrownError - hydra-eval-jobs\nscipy-1.3.3 not supported for interpreter python2.7
python27Packages.scipy_1_4: error: - ThrownError - hydra-eval-jobs\nscipy-1.4.1 not supported for interpreter python2.7
python27Packages.scrapy: error: - ThrownError - hydra-eval-jobs\nScrapy-2.4.1 not supported for interpreter python2.7
python27Packages.screeninfo: error: - ThrownError - hydra-eval-jobs\nscreeninfo-0.6.6 not supported for interpreter python2.7
python27Packages.secure: error: - ThrownError - hydra-eval-jobs\nsecure-0.2.1 not supported for interpreter python2.7
python27Packages.seekpath: error: - ThrownError - hydra-eval-jobs\nseekpath-2.0.1 not supported for interpreter python2.7
python27Packages.segments: error: - ThrownError - hydra-eval-jobs\nsegments-2.1.3 not supported for interpreter python2.7
python27Packages.sepaxml: error: - ThrownError - hydra-eval-jobs\nsepaxml-2.2.0 not supported for interpreter python2.7
python27Packages.seqdiag: error: - ThrownError - hydra-eval-jobs\nseqdiag-2.0.0 not supported for interpreter python2.7
python27Packages.sequoia: error: - ThrownError - hydra-eval-jobs\nsequoia not supported for interpreter python2.7
python27Packages.setuptools-rust: error: - ThrownError - hydra-eval-jobs\nsetuptools-rust-0.11.5 not supported for interpreter python2.7
python27Packages.shamir-mnemonic: error: - ThrownError - hydra-eval-jobs\nshamir-mnemonic-0.1.0 not supported for interpreter python2.7
python27Packages.shap: error: - ThrownError - hydra-eval-jobs\nshap-0.36.0 not supported for interpreter python2.7
python27Packages.shapely: error: - ThrownError - hydra-eval-jobs\nShapely-1.7.1 not supported for interpreter python2.7
python27Packages.shortuuid: error: - ThrownError - hydra-eval-jobs\nshortuuid-1.0.1 not supported for interpreter python2.7
python27Packages.simpleaudio: error: - ThrownError - hydra-eval-jobs\nsimpleaudio-1.0.4 not supported for interpreter python2.7
python27Packages.simpy: error: - ThrownError - hydra-eval-jobs\nsimpy-4.0.1 not supported for interpreter python2.7
python27Packages.skein: error: - ThrownError - hydra-eval-jobs\nskein-0.8.0 not supported for interpreter python2.7
python27Packages.slackclient: error: - ThrownError - hydra-eval-jobs\npython-slackclient-2.5.0 not supported for interpreter python2.7
python27Packages.slicer: error: - ThrownError - hydra-eval-jobs\nslicer-0.0.4 not supported for interpreter python2.7
python27Packages.slither-analyzer: error: - ThrownError - hydra-eval-jobs\nslither-analyzer-0.6.13 not supported for interpreter python2.7
python27Packages.slixmpp: error: - ThrownError - hydra-eval-jobs\nslixmpp-1.5.2 not supported for interpreter python2.7
python27Packages.slob: error: - ThrownError - hydra-eval-jobs\nslob-unstable-2016-11-03 not supported for interpreter python2.7
python27Packages.sly: error: - ThrownError - hydra-eval-jobs\nsly-0.4 not supported for interpreter python2.7
python27Packages.smart_open: error: - ThrownError - hydra-eval-jobs\nsmart_open-4.0.0 not supported for interpreter python2.7
python27Packages.smmap2: error: - ThrownError - hydra-eval-jobs\nsmmap2 has been deprecated, use smmap instead.
python27Packages.snapcast: error: - ThrownError - hydra-eval-jobs\nsnapcast-2.1.1 not supported for interpreter python2.7
python27Packages.sniffio: error: - ThrownError - hydra-eval-jobs\nsniffio-1.1.0 not supported for interpreter python2.7
python27Packages.snowflake-connector-python: error: - ThrownError - hydra-eval-jobs\nsnowflake-connector-python-2.3.6 not supported for interpreter python2.7
python27Packages.snscrape: error: - ThrownError - hydra-eval-jobs\nsnscrape-0.3.4 not supported for interpreter python2.7
python27Packages.softlayer: error: - ThrownError - hydra-eval-jobs\nsoftlayer-python-5.8.4 not supported for interpreter python2.7
python27Packages.solo-python: error: - ThrownError - hydra-eval-jobs\nsolo-python-0.0.26 not supported for interpreter python2.7
python27Packages.somajo: error: - ThrownError - hydra-eval-jobs\nSoMaJo-2.1.1 not supported for interpreter python2.7
python27Packages.sorl_thumbnail: error: - ThrownError - hydra-eval-jobs\nsorl-thumbnail-12.6.3 not supported for interpreter python2.7
python27Packages.sounddevice: error: - ThrownError - hydra-eval-jobs\nsounddevice-0.4.1 not supported for interpreter python2.7
python27Packages.sparse: error: - ThrownError - hydra-eval-jobs\nsparse-0.11.2 not supported for interpreter python2.7
python27Packages.sphinxcontrib-applehelp: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-applehelp-1.0.2 not supported for interpreter python2.7
python27Packages.sphinxcontrib-autoapi: error: - ThrownError - hydra-eval-jobs\nsphinx-autoapi-1.5.1 not supported for interpreter python2.7
python27Packages.sphinxcontrib-bibtex: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-bibtex-1.0.0 not supported for interpreter python2.7
python27Packages.sphinxcontrib-fulltoc: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-fulltoc-1.2.0 not supported for interpreter python2.7
python27Packages.sphinxcontrib-htmlhelp: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-htmlhelp-1.0.3 not supported for interpreter python2.7
python27Packages.sphinxcontrib-jsmath: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-jsmath-1.0.1 not supported for interpreter python2.7
python27Packages.sphinxcontrib-katex: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-katex-0.7.1 not supported for interpreter python2.7
python27Packages.sphinxcontrib-openapi: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-openapi-0.7.0 not supported for interpreter python2.7
python27Packages.sphinxcontrib-qthelp: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-qthelp-1.0.3 not supported for interpreter python2.7
python27Packages.sphinxcontrib-serializinghtml: error: - ThrownError - hydra-eval-jobs\nsphinxcontrib-serializinghtml-1.1.4 not supported for interpreter python2.7
python27Packages.spyder: error: - ThrownError - hydra-eval-jobs\nspyder-4.1.5 not supported for interpreter python2.7
python27Packages.spyder-kernels_0_5: error: - ThrownError - hydra-eval-jobs\nspyder-kernels-0.5.2 not supported for interpreter python2.7
python27Packages.sqlite-utils: error: - ThrownError - hydra-eval-jobs\nsqlite-utils-2.22 not supported for interpreter python2.7
python27Packages.srsly: error: - ThrownError - hydra-eval-jobs\nsrsly-2.3.2 not supported for interpreter python2.7
python27Packages.ssdp: error: - ThrownError - hydra-eval-jobs\nssdp-1.0.1 not supported for interpreter python2.7
python27Packages.sslib: error: - ThrownError - hydra-eval-jobs\nsslib-0.2.0 not supported for interpreter python2.7
python27Packages.starlette: error: - ThrownError - hydra-eval-jobs\nstarlette-0.13.8 not supported for interpreter python2.7
python27Packages.statsmodels: error: - ThrownError - hydra-eval-jobs\nstatsmodels-0.12.1 not supported for interpreter python2.7
python27Packages.stevedore: error: - ThrownError - hydra-eval-jobs\nstevedore-3.2.2 not supported for interpreter python2.7
python27Packages.streamz: error: - ThrownError - hydra-eval-jobs\nstreamz-0.6.1 not supported for interpreter python2.7
python27Packages.strictyaml: error: - ThrownError - hydra-eval-jobs\nstrictyaml-1.1.0 not supported for interpreter python2.7
python27Packages.stups-cli-support: error: - ThrownError - hydra-eval-jobs\nstups-cli-support-1.1.20 not supported for interpreter python2.7
python27Packages.stups-fullstop: error: - ThrownError - hydra-eval-jobs\nstups-fullstop-1.1.31 not supported for interpreter python2.7
python27Packages.stups-pierone: error: - ThrownError - hydra-eval-jobs\nstups-pierone-1.1.45 not supported for interpreter python2.7
python27Packages.stups-tokens: error: - ThrownError - hydra-eval-jobs\nstups-tokens-1.1.19 not supported for interpreter python2.7
python27Packages.stups-zign: error: - ThrownError - hydra-eval-jobs\nstups-zign-1.2 not supported for interpreter python2.7
python27Packages.stytra: error: - ThrownError - hydra-eval-jobs\nstytra-0.8.34 not supported for interpreter python2.7
python27Packages.sunpy: error: - ThrownError - hydra-eval-jobs\nsunpy-1.0.6 not supported for interpreter python2.7
python27Packages.svglib: error: - ThrownError - hydra-eval-jobs\nsvglib-1.0.1 not supported for interpreter python2.7
python27Packages.svgwrite: error: - ThrownError - hydra-eval-jobs\nsvgwrite-1.4 not supported for interpreter python2.7
python27Packages.swspotify: error: - ThrownError - hydra-eval-jobs\nSwSpotify-1.2.1 not supported for interpreter python2.7
python27Packages.tablib: error: - ThrownError - hydra-eval-jobs\ntablib-2.0.0 not supported for interpreter python2.7
python27Packages.tatsu: error: - ThrownError - hydra-eval-jobs\nTatSu-5.0.0 not supported for interpreter python2.7
python27Packages.tbm-utils: error: - ThrownError - hydra-eval-jobs\ntbm-utils-2.6.0 not supported for interpreter python2.7
python27Packages.telethon: error: - ThrownError - hydra-eval-jobs\ntelethon-1.14.0 not supported for interpreter python2.7
python27Packages.telethon-session-sqlalchemy: error: - ThrownError - hydra-eval-jobs\ntelethon-session-sqlalchemy-0.2.16 not supported for interpreter python2.7
python27Packages.tempora: error: - ThrownError - hydra-eval-jobs\ntempora-4.0.1 not supported for interpreter python2.7
python27Packages.tensorflow: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflow-build: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflow-build_1: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflow-build_2: error: - ThrownError - hydra-eval-jobs\ntensorflow-2.3.1 not supported for interpreter python2.7
python27Packages.tensorflowWithCuda: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflowWithoutCuda: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflow_1: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python2.7
python27Packages.tensorflow_2: error: - ThrownError - hydra-eval-jobs\ntensorflow-2.3.1 not supported for interpreter python2.7
python27Packages.tensorly: error: - ThrownError - hydra-eval-jobs\ntensorly-0.4.5 not supported for interpreter python2.7
python27Packages.test-tube: error: - ThrownError - hydra-eval-jobs\ntest-tube-0.7.5 not supported for interpreter python2.7
python27Packages.textacy: error: - ThrownError - hydra-eval-jobs\ntextacy-0.10.1 not supported for interpreter python2.7
python27Packages.threadpoolctl: error: - ThrownError - hydra-eval-jobs\nthreadpoolctl-2.1.0 not supported for interpreter python2.7
python27Packages.tiledb: error: - ThrownError - hydra-eval-jobs\ntiledb-0.6.6 not supported for interpreter python2.7
python27Packages.timezonefinder: error: - ThrownError - hydra-eval-jobs\ntimezonefinder-4.4.1 not supported for interpreter python2.7
python27Packages.tinycss2: error: - ThrownError - hydra-eval-jobs\ntinycss2-1.0.2 not supported for interpreter python2.7
python27Packages.tinydb: error: - ThrownError - hydra-eval-jobs\ntinydb-4.1.1 not supported for interpreter python2.7
python27Packages.tls-parser: error: - ThrownError - hydra-eval-jobs\ntls-parser-1.2.2 not supported for interpreter python2.7
python27Packages.toggl-cli: error: - ThrownError - hydra-eval-jobs\ntoggl-cli-2.2.1 not supported for interpreter python2.7
python27Packages.tokenizers: error: - ThrownError - hydra-eval-jobs\ntokenizers not supported for interpreter python2.7
python27Packages.topydo: error: - ThrownError - hydra-eval-jobs\npython3Packages.topydo was moved to topydo
python27Packages.torchgpipe: error: - ThrownError - hydra-eval-jobs\ntorchgpipe-0.0.7 not supported for interpreter python2.7
python27Packages.traits: error: - ThrownError - hydra-eval-jobs\ntraits-6.1.1 not supported for interpreter python2.7
python27Packages.traittypes: error: - ThrownError - hydra-eval-jobs\ntraittypes-unstable-2019-06-23 not supported for interpreter python2.7
python27Packages.transforms3d: error: - ThrownError - hydra-eval-jobs\ntransforms3d-unstable-2019-12-17 not supported for interpreter python2.7
python27Packages.transip: error: - ThrownError - hydra-eval-jobs\ntransip-api-2.0.0 not supported for interpreter python2.7
python27Packages.trezor: error: - ThrownError - hydra-eval-jobs\ntrezor-0.12.2 not supported for interpreter python2.7
python27Packages.trio: error: - ThrownError - hydra-eval-jobs\ntrio-0.17.0 not supported for interpreter python2.7
python27Packages.trytond: error: - ThrownError - hydra-eval-jobs\ntrytond-5.8.0 not supported for interpreter python2.7
python27Packages.tubeup: error: - ThrownError - hydra-eval-jobs\ntubeup-0.0.20 not supported for interpreter python2.7
python27Packages.twine: error: - ThrownError - hydra-eval-jobs\ntwine-3.2.0 not supported for interpreter python2.7
python27Packages.txaio: error: - ThrownError - hydra-eval-jobs\ntxaio-20.4.1 not supported for interpreter python2.7
python27Packages.typed-ast: error: - ThrownError - hydra-eval-jobs\ntyped-ast-1.4.1 not supported for interpreter python2.7
python27Packages.typeguard: error: - ThrownError - hydra-eval-jobs\ntypeguard-2.9.1 not supported for interpreter python2.7
python27Packages.typesystem: error: - ThrownError - hydra-eval-jobs\ntypesystem-0.2.4 not supported for interpreter python2.7
python27Packages.ueberzug: error: - ThrownError - hydra-eval-jobs\nueberzug-18.1.6 not supported for interpreter python2.7
python27Packages.unittest-xml-reporting: error: - ThrownError - hydra-eval-jobs\nunittest-xml-reporting-3.0.4 not supported for interpreter python2.7
python27Packages.unrpa: error: - ThrownError - hydra-eval-jobs\nunrpa-2.3.0 not supported for interpreter python2.7
python27Packages.update-copyright: error: - ThrownError - hydra-eval-jobs\nupdate-copyright-0.6.2 not supported for interpreter python2.7
python27Packages.update_checker: error: - ThrownError - hydra-eval-jobs\nupdate_checker-0.18.0 not supported for interpreter python2.7
python27Packages.uranium: error: - ThrownError - hydra-eval-jobs\nuranium-4.7.1 not supported for interpreter python2.7
python27Packages.uritools: error: - ThrownError - hydra-eval-jobs\nuritools-3.0.0 not supported for interpreter python2.7
python27Packages.urwid: error: - ThrownError - hydra-eval-jobs\nurwid-2.1.2 not supported for interpreter python2.7
python27Packages.uvicorn: error: - ThrownError - hydra-eval-jobs\nuvicorn-0.11.5 not supported for interpreter python2.7
python27Packages.uvloop: error: - ThrownError - hydra-eval-jobs\nuvloop-0.14.0 not supported for interpreter python2.7
python27Packages.validators: error: - ThrownError - hydra-eval-jobs\nvalidators-0.17.1 not supported for interpreter python2.7
python27Packages.vdirsyncer: error: - ThrownError - hydra-eval-jobs\nvdirsyncer-0.16.8 not supported for interpreter python2.7
python27Packages.vega: error: - ThrownError - hydra-eval-jobs\nvega-3.4.0 not supported for interpreter python2.7
python27Packages.venusian: error: - ThrownError - hydra-eval-jobs\nvenusian-3.0.0 not supported for interpreter python2.7
python27Packages.venvShellHook: error: - ThrownError - hydra-eval-jobs\nvenv-shell-hook not supported for interpreter python2.7
python27Packages.versioneer: error: - ThrownError - hydra-eval-jobs\nversioneer-0.19 not supported for interpreter python2.7
python27Packages.viewstate: error: - ThrownError - hydra-eval-jobs\nviewstate-0.4.3 not supported for interpreter python2.7
python27Packages.voluptuous-serialize: error: - ThrownError - hydra-eval-jobs\nvoluptuous-serialize-2.4.0 not supported for interpreter python2.7
python27Packages.vulture: error: - ThrownError - hydra-eval-jobs\nvulture-2.1 not supported for interpreter python2.7
python27Packages.weasyprint: error: - ThrownError - hydra-eval-jobs\nweasyprint-50 not supported for interpreter python2.7
python27Packages.webcolors: error: - ThrownError - hydra-eval-jobs\nwebcolors-1.11.1 not supported for interpreter python2.7
python27Packages.webdavclient3: error: - ThrownError - hydra-eval-jobs\nwebdavclient3-3.14.5 not supported for interpreter python2.7
python27Packages.websockets: error: - ThrownError - hydra-eval-jobs\nwebsockets-8.1 not supported for interpreter python2.7
python27Packages.webtest: error: - ThrownError - hydra-eval-jobs\nwebtest-2.0.32 not supported for interpreter python2.7
python27Packages.west: error: - ThrownError - hydra-eval-jobs\nwest-0.7.3 not supported for interpreter python2.7
python27Packages.whitenoise: error: - ThrownError - hydra-eval-jobs\nwhitenoise-5.2.0 not supported for interpreter python2.7
python27Packages.wled: error: - ThrownError - hydra-eval-jobs\nwled-0.4.4 not supported for interpreter python2.7
python27Packages.word2vec: error: - ThrownError - hydra-eval-jobs\nword2vec-0.11.1 not supported for interpreter python2.7
python27Packages.wordfreq: error: - ThrownError - hydra-eval-jobs\nwordfreq-2.3.2 not supported for interpreter python2.7
python27Packages.wxPython_4_1: error: - ThrownError - hydra-eval-jobs\nwxPython-4.1.0 not supported for interpreter python2.7
python27Packages.xarray: error: - ThrownError - hydra-eval-jobs\nxarray-0.16.1 not supported for interpreter python2.7
python27Packages.xdg: error: - ThrownError - hydra-eval-jobs\nxdg-4.0.1 not supported for interpreter python2.7
python27Packages.xdis: error: - ThrownError - hydra-eval-jobs\nxdis-5.0.5 not supported for interpreter python2.7
python27Packages.xdot: error: - ThrownError - hydra-eval-jobs\nxdot-1.1 not supported for interpreter python2.7
python27Packages.xenomapper: error: - ThrownError - hydra-eval-jobs\nxenomapper not supported for interpreter python2.7
python27Packages.xnd: error: - ThrownError - hydra-eval-jobs\nxnd-unstable-2019-08-01 not supported for interpreter python2.7
python27Packages.yahooweather: error: - ThrownError - hydra-eval-jobs\nyahooweather-0.10 not supported for interpreter python2.7
python27Packages.yamale: error: - ThrownError - hydra-eval-jobs\nyamale-3.0.4 not supported for interpreter python2.7
python27Packages.yappi: error: - ThrownError - hydra-eval-jobs\nyappi-1.3.0 not supported for interpreter python2.7
python27Packages.yowsup: error: - ThrownError - hydra-eval-jobs\nyowsup-3.2.3 not supported for interpreter python2.7
python27Packages.zarr: error: - ThrownError - hydra-eval-jobs\nzarr-2.5.0 not supported for interpreter python2.7
python27Packages.zeroconf: error: - ThrownError - hydra-eval-jobs\nzeroconf-0.28.6 not supported for interpreter python2.7
python27Packages.zict: error: - ThrownError - hydra-eval-jobs\nzict-2.0.0 not supported for interpreter python2.7
python27Packages.zigpy-cc: error: - ThrownError - hydra-eval-jobs\nzigpy-cc-0.5.2 not supported for interpreter python2.7
python27Packages.zigpy-xbee: error: - ThrownError - hydra-eval-jobs\nzigpy-xbee-0.13.0 not supported for interpreter python2.7
python27Packages.zigpy-zigate: error: - ThrownError - hydra-eval-jobs\nzigpy-zigate-0.7.2 not supported for interpreter python2.7
python27Packages.zimports: error: - ThrownError - hydra-eval-jobs\nzimports-0.2.0 not supported for interpreter python2.7
python27Packages.zipfile36: error: - ThrownError - hydra-eval-jobs\nzipfile36-0.1.3 not supported for interpreter python2.7
python27Packages.zm-py: error: - ThrownError - hydra-eval-jobs\nzm-py-0.4.0 not supported for interpreter python2.7
python27Packages.zulip: error: - ThrownError - hydra-eval-jobs\nzulip-0.7.0 not supported for interpreter python2.7
python37Packages.CDDB: error: - ThrownError - hydra-eval-jobs\nCDDB-1.4 not supported for interpreter python3.7
python37Packages.Lasagne: error: - ThrownError - hydra-eval-jobs\nLasagne-0.1 not supported for interpreter python3.7
python37Packages.PyLTI: error: - ThrownError - hydra-eval-jobs\nPyLTI-0.7.0 not supported for interpreter python3.7
python37Packages.PyWebDAV: error: - ThrownError - hydra-eval-jobs\nPyWebDAV-0.9.8 not supported for interpreter python3.7
python37Packages.WSGIProxy: error: - ThrownError - hydra-eval-jobs\nWSGIProxy-0.2.2 not supported for interpreter python3.7
python37Packages.accuweather: error: - ThrownError - hydra-eval-jobs\naccuweather-0.0.11 not supported for interpreter python3.7
python37Packages.affinity: error: - ThrownError - hydra-eval-jobs\naffinity-0.1.0 not supported for interpreter python3.7
python37Packages.aioimaplib: error: - ThrownError - hydra-eval-jobs\naioimaplib-0.7.15 not supported for interpreter python3.7
python37Packages.antlr4-python2-runtime: error: - ThrownError - hydra-eval-jobs\nantlr4-python2-runtime-4.8 not supported for interpreter python3.7
python37Packages.appleseed: error: - ThrownError - hydra-eval-jobs\nappleseed not supported for interpreter python3.7
python37Packages.application: error: - ThrownError - hydra-eval-jobs\npython-application-2.8.0 not supported for interpreter python3.7
python37Packages.asana: error: - ThrownError - hydra-eval-jobs\nasana-0.10.3 not supported for interpreter python3.7
python37Packages.backports_os: error: - ThrownError - hydra-eval-jobs\nbackports.os-0.1.1 not supported for interpreter python3.7
python37Packages.bitbucket-cli: error: - ThrownError - hydra-eval-jobs\nbitbucket-cli-0.5.1 not supported for interpreter python3.7
python37Packages.bitbucket_api: error: - ThrownError - hydra-eval-jobs\nbitbucket-api-0.5.0 not supported for interpreter python3.7
python37Packages.box2d: error: - ThrownError - hydra-eval-jobs\nBox2D-2.3.2 not supported for interpreter python3.7
python37Packages.brother: error: - ThrownError - hydra-eval-jobs\nbrother-0.1.18 not supported for interpreter python3.7
python37Packages.browsermob-proxy: error: - ThrownError - hydra-eval-jobs\nbrowsermob-proxy not supported for interpreter python3.7
python37Packages.bugseverywhere: error: - ThrownError - hydra-eval-jobs\nbugseverywhere has been removed: Abandoned by upstream.
python37Packages.cdecimal: error: - ThrownError - hydra-eval-jobs\ncdecimal-2.3 not supported for interpreter python3.7
python37Packages.cheetah: error: - ThrownError - hydra-eval-jobs\ncheetah-2.4.4 not supported for interpreter python3.7
python37Packages.cjson: error: - ThrownError - hydra-eval-jobs\npython-cjson-1.2.2 not supported for interpreter python3.7
python37Packages.cliapp: error: - ThrownError - hydra-eval-jobs\ncliapp-1.20150305 not supported for interpreter python3.7
python37Packages.closure-linter: error: - ThrownError - hydra-eval-jobs\nclosure-linter-2.3.19 not supported for interpreter python3.7
python37Packages.cmdtest: error: - ThrownError - hydra-eval-jobs\ncmdtest-0.32 not supported for interpreter python3.7
python37Packages.contextvars: error: - ThrownError - hydra-eval-jobs\ncontextvars-2.4 not supported for interpreter python3.7
python37Packages.cryptacular: error: - ThrownError - hydra-eval-jobs\ncryptacular-1.5.5 not supported for interpreter python3.7
python37Packages.darcsver: error: - ThrownError - hydra-eval-jobs\ndarcsver-1.7.4 not supported for interpreter python3.7
python37Packages.dataclasses: error: - ThrownError - hydra-eval-jobs\ndataclasses-0.7 not supported for interpreter python3.7
python37Packages.demjson: error: - ThrownError - hydra-eval-jobs\ndemjson-2.2.4 not supported for interpreter python3.7
python37Packages.deskcon: error: - ThrownError - hydra-eval-jobs\ndeskcon-0.3 not supported for interpreter python3.7
python37Packages.detox: error: - ThrownError - hydra-eval-jobs\ndetox is no longer maintained, and was broken since may 2019
python37Packages.diskcache: error: - ThrownError - hydra-eval-jobs\ndiskcache-4.1.0 not supported for interpreter python3.7
python37Packages.django_evolution: error: - ThrownError - hydra-eval-jobs\ndjango_evolution-2.0 not supported for interpreter python3.7
python37Packages.dtopt: error: - ThrownError - hydra-eval-jobs\ndtopt-0.1 not supported for interpreter python3.7
python37Packages.easysnmp: error: - ThrownError - hydra-eval-jobs\neasysnmp-0.2.5 not supported for interpreter python3.7
python37Packages.enum: error: - ThrownError - hydra-eval-jobs\nenum-0.4.7 not supported for interpreter python3.7
python37Packages.eventlib: error: - ThrownError - hydra-eval-jobs\npython-eventlib-0.2.4 not supported for interpreter python3.7
python37Packages.evernote: error: - ThrownError - hydra-eval-jobs\nevernote-1.25.3 not supported for interpreter python3.7
python37Packages.faulthandler: error: - ThrownError - hydra-eval-jobs\nfaulthandler is built into python3.7
python37Packages.fdint: error: - ThrownError - hydra-eval-jobs\nfdint-2.0.2 not supported for interpreter python3.7
python37Packages.flask_ldap_login: error: - ThrownError - hydra-eval-jobs\nflask-ldap-login-0.3.4 not supported for interpreter python3.7
python37Packages.flup: error: - ThrownError - hydra-eval-jobs\nflup-1.0.3 not supported for interpreter python3.7
python37Packages.fudge: error: - ThrownError - hydra-eval-jobs\nfudge-1.1.1 not supported for interpreter python3.7
python37Packages.futures: error: - ThrownError - hydra-eval-jobs\nfutures-3.3.0 not supported for interpreter python3.7
python37Packages.gaia: error: - ThrownError - hydra-eval-jobs\ngaia not supported for interpreter python3.7
python37Packages.gateone: error: - ThrownError - hydra-eval-jobs\ngateone-1.2-0d57c3 not supported for interpreter python3.7
python37Packages.gdrivefs: error: - ThrownError - hydra-eval-jobs\ngdrivefs-0.14.12 not supported for interpreter python3.7
python37Packages.geeknote: error: - ThrownError - hydra-eval-jobs\ngeeknote-2015-05-11 not supported for interpreter python3.7
python37Packages.gitdb2: error: - ThrownError - hydra-eval-jobs\ngitdb2 has been deprecated, use gitdb instead.
python37Packages.glances: error: - ThrownError - hydra-eval-jobs\nglances has moved to pkgs.glances
python37Packages.globre: error: - ThrownError - hydra-eval-jobs\nglobre-0.1.5 not supported for interpreter python3.7
python37Packages.gnutls: error: - ThrownError - hydra-eval-jobs\npython-gnutls-3.1.3 not supported for interpreter python3.7
python37Packages.grib-api: error: - ThrownError - hydra-eval-jobs\ngrib-api not supported for interpreter python3.7
python37Packages.gurobipy: error: - AssertionError - hydra-eval-jobs\nat: (2:1) in file: /home/infinisil/src/nixpkgs/pkgs/development/python-modules/gurobipy/linux.nix\n\n     1| { fetchurl, python }:\n     2| assert python.pkgs.isPy27;\n      | ^\n     3| \n\nassertion '(python).pkgs.isPy27' failed at
python37Packages.gwyddion: error: - ThrownError - hydra-eval-jobs\ngwyddion not supported for interpreter python3.7
python37Packages.hg-git: error: - ThrownError - hydra-eval-jobs\nhg-git-0.8.12 not supported for interpreter python3.7
python37Packages.hgsvn: error: - ThrownError - hydra-eval-jobs\nhgsvn-0.3.15 not supported for interpreter python3.7
python37Packages.hsaudiotag: error: - ThrownError - hydra-eval-jobs\nhsaudiotag-1.1.1 not supported for interpreter python3.7
python37Packages.htmltreediff: error: - ThrownError - hydra-eval-jobs\nhtmltreediff-0.1.2 not supported for interpreter python3.7
python37Packages.http_signature: error: - ThrownError - hydra-eval-jobs\nhttp_signature-0.1.4 not supported for interpreter python3.7
python37Packages.impacket: error: - ThrownError - hydra-eval-jobs\nimpacket-0.9.21 not supported for interpreter python3.7
python37Packages.ipaddr: error: - ThrownError - hydra-eval-jobs\nipaddr-2.2.0 not supported for interpreter python3.7
python37Packages.jabberbot: error: - ThrownError - hydra-eval-jobs\njabberbot-0.16 not supported for interpreter python3.7
python37Packages.jsonrpclib: error: - ThrownError - hydra-eval-jobs\njsonrpclib-0.1.7 not supported for interpreter python3.7
python37Packages.kaa-base: error: - ThrownError - hydra-eval-jobs\nkaa-base-0.99.2dev-384-2b73caca not supported for interpreter python3.7
python37Packages.kaa-metadata: error: - ThrownError - hydra-eval-jobs\nkaa-metadata-0.7.8dev-r4569-20111003 not supported for interpreter python3.7
python37Packages.koji: error: - ThrownError - hydra-eval-jobs\nkoji-1.14.3 not supported for interpreter python3.7
python37Packages.konfig: error: - ThrownError - hydra-eval-jobs\nkonfig-1.1 not supported for interpreter python3.7
python37Packages.ldaptor: error: - ThrownError - hydra-eval-jobs\nldaptor-19.1.0 not supported for interpreter python3.7
python37Packages.le: error: - ThrownError - hydra-eval-jobs\nle-1.4.29 not supported for interpreter python3.7
python37Packages.libnl-python: error: - ThrownError - hydra-eval-jobs\nlibnl not supported for interpreter python3.7
python37Packages.libplist: error: - ThrownError - hydra-eval-jobs\nlibplist not supported for interpreter python3.7
python37Packages.lightblue: error: - ThrownError - hydra-eval-jobs\nlightblue-0.4 not supported for interpreter python3.7
python37Packages.lpod: error: - ThrownError - hydra-eval-jobs\npython-lpod-1.1.7 not supported for interpreter python3.7
python37Packages.lsi: error: - ThrownError - hydra-eval-jobs\nlsi-0.4.0 not supported for interpreter python3.7
python37Packages.lxc: error: - ThrownError - hydra-eval-jobs\npython-lxc-unstable-2016-08-25 not supported for interpreter python3.7
python37Packages.manifestparser: error: - ThrownError - hydra-eval-jobs\nmanifestparser-1.1 not supported for interpreter python3.7
python37Packages.mapsplotlib: error: - ThrownError - hydra-eval-jobs\nmapsplotlib-1.2.1 not supported for interpreter python3.7
python37Packages.marionette-harness: error: - ThrownError - hydra-eval-jobs\nmarionette-harness-5.0.0 not supported for interpreter python3.7
python37Packages.marionette_driver: error: - ThrownError - hydra-eval-jobs\nmarionette_driver-3.0.0 not supported for interpreter python3.7
python37Packages.marisa: error: - ThrownError - hydra-eval-jobs\nmarisa-1.3.40 not supported for interpreter python3.7
python37Packages.meliae: error: - ThrownError - hydra-eval-jobs\nmeliae-0.4.0 not supported for interpreter python3.7
python37Packages.metaphone: error: - ThrownError - hydra-eval-jobs\nmetaphone-0.6 not supported for interpreter python3.7
python37Packages.mezzanine: error: - ThrownError - hydra-eval-jobs\nMezzanine-4.3.1 not supported for interpreter python3.7
python37Packages.mmpython: error: - ThrownError - hydra-eval-jobs\nmmpython-0.4.10 not supported for interpreter python3.7
python37Packages.modestmaps: error: - ThrownError - hydra-eval-jobs\nModestMaps-1.4.7 not supported for interpreter python3.7
python37Packages.moinmoin: error: - ThrownError - hydra-eval-jobs\nmoinmoin-1.9.10 not supported for interpreter python3.7
python37Packages.mozinfo: error: - ThrownError - hydra-eval-jobs\nmozinfo-1.1.0 not supported for interpreter python3.7
python37Packages.mozlog: error: - ThrownError - hydra-eval-jobs\nmozlog-5.0 not supported for interpreter python3.7
python37Packages.mozterm: error: - ThrownError - hydra-eval-jobs\nmozterm-1.0.0 not supported for interpreter python3.7
python37Packages.mpd: error: - ThrownError - hydra-eval-jobs\npython-mpd-0.3.0 not supported for interpreter python3.7
python37Packages.mrbob: error: - ThrownError - hydra-eval-jobs\nmr-bob-0.1.2 not supported for interpreter python3.7
python37Packages.muttils: error: - ThrownError - hydra-eval-jobs\nmuttils-1.3 not supported for interpreter python3.7
python37Packages.mwlib: error: - ThrownError - hydra-eval-jobs\nmwlib-0.16.1 not supported for interpreter python3.7
python37Packages.mwlib-ext: error: - ThrownError - hydra-eval-jobs\nmwlib.ext-0.13.2 not supported for interpreter python3.7
python37Packages.namebench: error: - ThrownError - hydra-eval-jobs\nnamebench-1.3.1 not supported for interpreter python3.7
python37Packages.neuronpy: error: - ThrownError - hydra-eval-jobs\nneuronpy-0.1.6 not supported for interpreter python3.7
python37Packages.nevow: error: - ThrownError - hydra-eval-jobs\nNevow-0.14.5 not supported for interpreter python3.7
python37Packages.nitpick: error: - ThrownError - hydra-eval-jobs\nnitpick-1.1 not supported for interpreter python3.7
python37Packages.nixpart0: error: - ThrownError - hydra-eval-jobs\nnixpart-0.4.1 not supported for interpreter python3.7
python37Packages.nxt-python: error: - ThrownError - hydra-eval-jobs\nnxt-python-unstable-20160819 not supported for interpreter python3.7
python37Packages.opencv: error: - ThrownError - hydra-eval-jobs\nopencv not supported for interpreter python3.7
python37Packages.pagerduty: error: - ThrownError - hydra-eval-jobs\npagerduty-0.2.1 not supported for interpreter python3.7
python37Packages.pathlib: error: - ThrownError - hydra-eval-jobs\npathlib-1.0.1 not supported for interpreter python3.7
python37Packages.percol: error: - ThrownError - hydra-eval-jobs\npercol-0.2.1 not supported for interpreter python3.7
python37Packages.progressbar231: error: - ThrownError - hydra-eval-jobs\nprogressbar231-2.3.1 not supported for interpreter python3.7
python37Packages.pyGtkGlade: error: - ThrownError - hydra-eval-jobs\npygtk-2.24.0 not supported for interpreter python3.7
python37Packages.pyPdf: error: - ThrownError - hydra-eval-jobs\npyPdf-1.13 not supported for interpreter python3.7
python37Packages.pyamf: error: - ThrownError - hydra-eval-jobs\nPyAMF-0.8.0 not supported for interpreter python3.7
python37Packages.pyblosxom: error: - ThrownError - hydra-eval-jobs\npyblosxom-1.5.3 not supported for interpreter python3.7
python37Packages.pycapnp: error: - ThrownError - hydra-eval-jobs\npycapnp-0.6.4 not supported for interpreter python3.7
python37Packages.pycarddav: error: - ThrownError - hydra-eval-jobs\npycarddav-0.7.0 not supported for interpreter python3.7
python37Packages.pycassa: error: - ThrownError - hydra-eval-jobs\npycassa-1.11.2 not supported for interpreter python3.7
python37Packages.pychart: error: - ThrownError - hydra-eval-jobs\npychart-1.39 not supported for interpreter python3.7
python37Packages.pycryptopp: error: - ThrownError - hydra-eval-jobs\npycryptopp-0.7.1.869544967005693312591928092448767568728501330214 not supported for interpreter python3.7
python37Packages.pycurl2: error: - ThrownError - hydra-eval-jobs\npycurl2-7.20.0 not supported for interpreter python3.7
python37Packages.pyechonest: error: - ThrownError - hydra-eval-jobs\npyechonest-9.0.0 not supported for interpreter python3.7
python37Packages.pyexcelerator: error: - ThrownError - hydra-eval-jobs\npyexcelerator-0.6.4.1 not supported for interpreter python3.7
python37Packages.pyexiv2: error: - ThrownError - hydra-eval-jobs\npyexiv2 not supported for interpreter python3.7
python37Packages.pygtk: error: - ThrownError - hydra-eval-jobs\npygtk-2.24.0 not supported for interpreter python3.7
python37Packages.pykickstart: error: - ThrownError - hydra-eval-jobs\npykickstart-1.99.39 not supported for interpreter python3.7
python37Packages.pylibgen: error: - ThrownError - hydra-eval-jobs\npylibgen is unmaintained upstreamed, and removed from nixpkgs
python37Packages.pymssql: error: - ThrownError - hydra-eval-jobs\npymssql has been abandoned upstream.
python37Packages.pync: error: - ThrownError - hydra-eval-jobs\npync-2.0.3 not supported for interpreter python3.7
python37Packages.pyobjc: error: - ThrownError - hydra-eval-jobs\npyobjc can only be built on Mac OS
python37Packages.pypoppler: error: - ThrownError - hydra-eval-jobs\npypoppler-0.12.2 not supported for interpreter python3.7
python37Packages.pyptlib: error: - ThrownError - hydra-eval-jobs\npyptlib-0.0.6 not supported for interpreter python3.7
python37Packages.pyreport: error: - ThrownError - hydra-eval-jobs\npyreport-0.3.4c not supported for interpreter python3.7
python37Packages.pysparse: error: - ThrownError - hydra-eval-jobs\npysparse-1.3-dev not supported for interpreter python3.7
python37Packages.pyspread: error: - ThrownError - hydra-eval-jobs\npyspread-1.99.4 not supported for interpreter python3.7
python37Packages.pysqlite: error: - ThrownError - hydra-eval-jobs\npysqlite-2.8.3 not supported for interpreter python3.7
python37Packages.pystringtemplate: error: - ThrownError - hydra-eval-jobs\nPyStringTemplate-3.2b1 not supported for interpreter python3.7
python37Packages.pysvn: error: - ThrownError - hydra-eval-jobs\npysvn-1.8.0 not supported for interpreter python3.7
python37Packages.python-otr: error: - ThrownError - hydra-eval-jobs\npython-otr-1.2.0 not supported for interpreter python3.7
python37Packages.python-sybase: error: - ThrownError - hydra-eval-jobs\npython-sybase-0.40pre2 not supported for interpreter python3.7
python37Packages.python-wifi: error: - ThrownError - hydra-eval-jobs\npython-wifi-0.6.1 not supported for interpreter python3.7
python37Packages.python2-pythondialog: error: - ThrownError - hydra-eval-jobs\npython2-pythondialog-3.5.1 not supported for interpreter python3.7
python37Packages.pythonIRClib: error: - ThrownError - hydra-eval-jobs\nirclib-0.4.8 not supported for interpreter python3.7
python37Packages.python_statsd: error: - ThrownError - hydra-eval-jobs\npython-statsd-2.1.0 not supported for interpreter python3.7
python37Packages.pythonmagick: error: - ThrownError - hydra-eval-jobs\npythonmagick-0.9.16 not supported for interpreter python3.7
python37Packages.pytorchWithCuda: error: - ThrownError - hydra-eval-jobs\nFailed to evaluate cudatoolkit-10.2.89: «unfree»: has an unfree license (‘unfree’)
python37Packages.pyxml: error: - ThrownError - hydra-eval-jobs\nPyXML not supported for interpreter python3.7
python37Packages.qpid-python: error: - ThrownError - hydra-eval-jobs\nqpid-python-0.32 not supported for interpreter python3.7
python37Packages.qscintilla: error: - ThrownError - hydra-eval-jobs\nqscintilla not supported for interpreter python3.7
python37Packages.qscintilla-qt4: error: - ThrownError - hydra-eval-jobs\nqscintilla not supported for interpreter python3.7
python37Packages.qserve: error: - ThrownError - hydra-eval-jobs\nqserve-0.2.8 not supported for interpreter python3.7
python37Packages.recaptcha_client: error: - ThrownError - hydra-eval-jobs\nrecaptcha-client-1.0.6 not supported for interpreter python3.7
python37Packages.rhpl: error: - ThrownError - hydra-eval-jobs\nrhpl not supported for interpreter python3.7
python37Packages.rig: error: - ThrownError - hydra-eval-jobs\nrig-2.4.1 not supported for interpreter python3.7
python37Packages.robotframework-ride: error: - ThrownError - hydra-eval-jobs\nrobotframework-ride-1.2.3 not supported for interpreter python3.7
python37Packages.rpkg: error: - ThrownError - hydra-eval-jobs\nrpkg-1.50 not supported for interpreter python3.7
python37Packages.ruamel_ordereddict: error: - ThrownError - hydra-eval-jobs\nruamel.ordereddict-0.4.15 not supported for interpreter python3.7
python37Packages.sandboxlib: error: - ThrownError - hydra-eval-jobs\nsandboxlib-0.31 not supported for interpreter python3.7
python37Packages.semantic: error: - ThrownError - hydra-eval-jobs\nsemantic-1.0.3 not supported for interpreter python3.7
python37Packages.serversyncstorage: error: - ThrownError - hydra-eval-jobs\nserversyncstorage-1.6.14 not supported for interpreter python3.7
python37Packages.simpleai: error: - ThrownError - hydra-eval-jobs\nsimpleai-0.8.2 not supported for interpreter python3.7
python37Packages.simpleparse: error: - ThrownError - hydra-eval-jobs\nsimpleparse-2.2.2 not supported for interpreter python3.7
python37Packages.sipsimple: error: - ThrownError - hydra-eval-jobs\nsipsimple-3.4.2 not supported for interpreter python3.7
python37Packages.slowaes: error: - ThrownError - hydra-eval-jobs\nslowaes-0.1a1 not supported for interpreter python3.7
python37Packages.smmap2: error: - ThrownError - hydra-eval-jobs\nsmmap2 has been deprecated, use smmap instead.
python37Packages.snug: error: - ThrownError - hydra-eval-jobs\nsnug-1.3.4 not supported for interpreter python3.7
python37Packages.spambayes: error: - ThrownError - hydra-eval-jobs\nspambayes-1.1b3 not supported for interpreter python3.7
python37Packages.sqlite3dbm: error: - ThrownError - hydra-eval-jobs\nsqlite3dbm-0.1.4 not supported for interpreter python3.7
python37Packages.squaremap: error: - ThrownError - hydra-eval-jobs\nsquaremap-1.0.5 not supported for interpreter python3.7
python37Packages.stompclient: error: - ThrownError - hydra-eval-jobs\nstompclient-0.3.2 not supported for interpreter python3.7
python37Packages.subprocess32: error: - ThrownError - hydra-eval-jobs\nsubprocess32-3.5.4 not supported for interpreter python3.7
python37Packages.suds: error: - ThrownError - hydra-eval-jobs\nsuds-0.4 not supported for interpreter python3.7
python37Packages.svg2tikz: error: - ThrownError - hydra-eval-jobs\nsvg2tikz-1.0.0 not supported for interpreter python3.7
python37Packages.tarman: error: - ThrownError - hydra-eval-jobs\ntarman-0.1.3 not supported for interpreter python3.7
python37Packages.thumbor: error: - ThrownError - hydra-eval-jobs\nthumbor-6.7.0 not supported for interpreter python3.7
python37Packages.thumborPexif: error: - ThrownError - hydra-eval-jobs\nthumbor-pexif-0.14.1 not supported for interpreter python3.7
python37Packages.tilestache: error: - ThrownError - hydra-eval-jobs\ntilestache-1.51.14 not supported for interpreter python3.7
python37Packages.topydo: error: - ThrownError - hydra-eval-jobs\npython3Packages.topydo was moved to topydo
python37Packages.trollius: error: - ThrownError - hydra-eval-jobs\ntrollius-2.2.post1 not supported for interpreter python3.7
python37Packages.ttystatus: error: - ThrownError - hydra-eval-jobs\nttystatus-0.23 not supported for interpreter python3.7
python37Packages.umemcache: error: - ThrownError - hydra-eval-jobs\numemcache-1.6.3 not supported for interpreter python3.7
python37Packages.web: error: - ThrownError - hydra-eval-jobs\nweb.py-0.61 not supported for interpreter python3.7
python37Packages.wptserve: error: - ThrownError - hydra-eval-jobs\nwptserve-3.0 not supported for interpreter python3.7
python37Packages.wxPython: error: - ThrownError - hydra-eval-jobs\nwxPython-3.0.2.0 not supported for interpreter python3.7
python37Packages.wxPython30: error: - ThrownError - hydra-eval-jobs\nwxPython-3.0.2.0 not supported for interpreter python3.7
python37Packages.xcaplib: error: - ThrownError - hydra-eval-jobs\npython-xcaplib-1.2.1 not supported for interpreter python3.7
python37Packages.xmpppy: error: - ThrownError - hydra-eval-jobs\nxmpp.py-0.5.0rc1 not supported for interpreter python3.7
python37Packages.yanc: error: - ThrownError - hydra-eval-jobs\nyanc-0.3.3 not supported for interpreter python3.7
python37Packages.yenc: error: - ThrownError - hydra-eval-jobs\nyenc-0.4.0 not supported for interpreter python3.7
python37Packages.yt: error: - ThrownError - hydra-eval-jobs\nyt-3.6.0 not supported for interpreter python3.7
python37Packages.zigpy-cc: error: - ThrownError - hydra-eval-jobs\nzigpy-cc-0.5.2 not supported for interpreter python3.7
python37Packages.zigpy-xbee: error: - ThrownError - hydra-eval-jobs\nzigpy-xbee-0.13.0 not supported for interpreter python3.7
python37Packages.zigpy-zigate: error: - ThrownError - hydra-eval-jobs\nzigpy-zigate-0.7.2 not supported for interpreter python3.7
python37Packages.zipfile36: error: - ThrownError - hydra-eval-jobs\nzipfile36-0.1.3 not supported for interpreter python3.7
python38Packages.CDDB: error: - ThrownError - hydra-eval-jobs\nCDDB-1.4 not supported for interpreter python3.8
python38Packages.Lasagne: error: - ThrownError - hydra-eval-jobs\nLasagne-0.1 not supported for interpreter python3.8
python38Packages.PyLTI: error: - ThrownError - hydra-eval-jobs\nPyLTI-0.7.0 not supported for interpreter python3.8
python38Packages.PyWebDAV: error: - ThrownError - hydra-eval-jobs\nPyWebDAV-0.9.8 not supported for interpreter python3.8
python38Packages.WSGIProxy: error: - ThrownError - hydra-eval-jobs\nWSGIProxy-0.2.2 not supported for interpreter python3.8
python38Packages.affinity: error: - ThrownError - hydra-eval-jobs\naffinity-0.1.0 not supported for interpreter python3.8
python38Packages.aioimaplib: error: - ThrownError - hydra-eval-jobs\naioimaplib-0.7.15 not supported for interpreter python3.8
python38Packages.antlr4-python2-runtime: error: - ThrownError - hydra-eval-jobs\nantlr4-python2-runtime-4.8 not supported for interpreter python3.8
python38Packages.apache-airflow: error: - ThrownError - hydra-eval-jobs\napache-airflow-1.10.5 not supported for interpreter python3.8
python38Packages.appleseed: error: - ThrownError - hydra-eval-jobs\nappleseed not supported for interpreter python3.8
python38Packages.application: error: - ThrownError - hydra-eval-jobs\npython-application-2.8.0 not supported for interpreter python3.8
python38Packages.asana: error: - ThrownError - hydra-eval-jobs\nasana-0.10.3 not supported for interpreter python3.8
python38Packages.azure-identity: error: - ThrownError - hydra-eval-jobs\nazure-identity-1.4.1 not supported for interpreter python3.8
python38Packages.backports_os: error: - ThrownError - hydra-eval-jobs\nbackports.os-0.1.1 not supported for interpreter python3.8
python38Packages.bitbucket-cli: error: - ThrownError - hydra-eval-jobs\nbitbucket-cli-0.5.1 not supported for interpreter python3.8
python38Packages.bitbucket_api: error: - ThrownError - hydra-eval-jobs\nbitbucket-api-0.5.0 not supported for interpreter python3.8
python38Packages.box2d: error: - ThrownError - hydra-eval-jobs\nBox2D-2.3.2 not supported for interpreter python3.8
python38Packages.browsermob-proxy: error: - ThrownError - hydra-eval-jobs\nbrowsermob-proxy not supported for interpreter python3.8
python38Packages.bugseverywhere: error: - ThrownError - hydra-eval-jobs\nbugseverywhere has been removed: Abandoned by upstream.
python38Packages.cadquery: error: - ThrownError - hydra-eval-jobs\ncadquery-2.0 not supported for interpreter python3.8
python38Packages.cdecimal: error: - ThrownError - hydra-eval-jobs\ncdecimal-2.3 not supported for interpreter python3.8
python38Packages.cheetah: error: - ThrownError - hydra-eval-jobs\ncheetah-2.4.4 not supported for interpreter python3.8
python38Packages.cjson: error: - ThrownError - hydra-eval-jobs\npython-cjson-1.2.2 not supported for interpreter python3.8
python38Packages.cliapp: error: - ThrownError - hydra-eval-jobs\ncliapp-1.20150305 not supported for interpreter python3.8
python38Packages.closure-linter: error: - ThrownError - hydra-eval-jobs\nclosure-linter-2.3.19 not supported for interpreter python3.8
python38Packages.cmdtest: error: - ThrownError - hydra-eval-jobs\ncmdtest-0.32 not supported for interpreter python3.8
python38Packages.contextvars: error: - ThrownError - hydra-eval-jobs\ncontextvars-2.4 not supported for interpreter python3.8
python38Packages.cryptacular: error: - ThrownError - hydra-eval-jobs\ncryptacular-1.5.5 not supported for interpreter python3.8
python38Packages.darcsver: error: - ThrownError - hydra-eval-jobs\ndarcsver-1.7.4 not supported for interpreter python3.8
python38Packages.dataclasses: error: - ThrownError - hydra-eval-jobs\ndataclasses-0.7 not supported for interpreter python3.8
python38Packages.dcmstack: error: - ThrownError - hydra-eval-jobs\ndcmstack-0.8 not supported for interpreter python3.8
python38Packages.demjson: error: - ThrownError - hydra-eval-jobs\ndemjson-2.2.4 not supported for interpreter python3.8
python38Packages.deskcon: error: - ThrownError - hydra-eval-jobs\ndeskcon-0.3 not supported for interpreter python3.8
python38Packages.detox: error: - ThrownError - hydra-eval-jobs\ndetox is no longer maintained, and was broken since may 2019
python38Packages.diskcache: error: - ThrownError - hydra-eval-jobs\ndiskcache-4.1.0 not supported for interpreter python3.8
python38Packages.django_evolution: error: - ThrownError - hydra-eval-jobs\ndjango_evolution-2.0 not supported for interpreter python3.8
python38Packages.dtopt: error: - ThrownError - hydra-eval-jobs\ndtopt-0.1 not supported for interpreter python3.8
python38Packages.easysnmp: error: - ThrownError - hydra-eval-jobs\neasysnmp-0.2.5 not supported for interpreter python3.8
python38Packages.enum: error: - ThrownError - hydra-eval-jobs\nenum-0.4.7 not supported for interpreter python3.8
python38Packages.eventlib: error: - ThrownError - hydra-eval-jobs\npython-eventlib-0.2.4 not supported for interpreter python3.8
python38Packages.evernote: error: - ThrownError - hydra-eval-jobs\nevernote-1.25.3 not supported for interpreter python3.8
python38Packages.faulthandler: error: - ThrownError - hydra-eval-jobs\nfaulthandler is built into python3.8
python38Packages.fdint: error: - ThrownError - hydra-eval-jobs\nfdint-2.0.2 not supported for interpreter python3.8
python38Packages.flask_ldap_login: error: - ThrownError - hydra-eval-jobs\nflask-ldap-login-0.3.4 not supported for interpreter python3.8
python38Packages.flup: error: - ThrownError - hydra-eval-jobs\nflup-1.0.3 not supported for interpreter python3.8
python38Packages.fudge: error: - ThrownError - hydra-eval-jobs\nfudge-1.1.1 not supported for interpreter python3.8
python38Packages.futures: error: - ThrownError - hydra-eval-jobs\nfutures-3.3.0 not supported for interpreter python3.8
python38Packages.gaia: error: - ThrownError - hydra-eval-jobs\ngaia not supported for interpreter python3.8
python38Packages.gateone: error: - ThrownError - hydra-eval-jobs\ngateone-1.2-0d57c3 not supported for interpreter python3.8
python38Packages.gdrivefs: error: - ThrownError - hydra-eval-jobs\ngdrivefs-0.14.12 not supported for interpreter python3.8
python38Packages.geeknote: error: - ThrownError - hydra-eval-jobs\ngeeknote-2015-05-11 not supported for interpreter python3.8
python38Packages.gitdb2: error: - ThrownError - hydra-eval-jobs\ngitdb2 has been deprecated, use gitdb instead.
python38Packages.glances: error: - ThrownError - hydra-eval-jobs\nglances has moved to pkgs.glances
python38Packages.globre: error: - ThrownError - hydra-eval-jobs\nglobre-0.1.5 not supported for interpreter python3.8
python38Packages.gnutls: error: - ThrownError - hydra-eval-jobs\npython-gnutls-3.1.3 not supported for interpreter python3.8
python38Packages.grib-api: error: - ThrownError - hydra-eval-jobs\ngrib-api not supported for interpreter python3.8
python38Packages.gurobipy: error: - AssertionError - hydra-eval-jobs\nat: (2:1) in file: /home/infinisil/src/nixpkgs/pkgs/development/python-modules/gurobipy/linux.nix\n\n     1| { fetchurl, python }:\n     2| assert python.pkgs.isPy27;\n      | ^\n     3| \n\nassertion '(python).pkgs.isPy27' failed at
python38Packages.gwyddion: error: - ThrownError - hydra-eval-jobs\ngwyddion not supported for interpreter python3.8
python38Packages.hg-git: error: - ThrownError - hydra-eval-jobs\nhg-git-0.8.12 not supported for interpreter python3.8
python38Packages.hgsvn: error: - ThrownError - hydra-eval-jobs\nhgsvn-0.3.15 not supported for interpreter python3.8
python38Packages.hsaudiotag: error: - ThrownError - hydra-eval-jobs\nhsaudiotag-1.1.1 not supported for interpreter python3.8
python38Packages.htmltreediff: error: - ThrownError - hydra-eval-jobs\nhtmltreediff-0.1.2 not supported for interpreter python3.8
python38Packages.http_signature: error: - ThrownError - hydra-eval-jobs\nhttp_signature-0.1.4 not supported for interpreter python3.8
python38Packages.ibis-framework: error: - ThrownError - hydra-eval-jobs\nibis-framework-1.3.0 not supported for interpreter python3.8
python38Packages.impacket: error: - ThrownError - hydra-eval-jobs\nimpacket-0.9.21 not supported for interpreter python3.8
python38Packages.ipaddr: error: - ThrownError - hydra-eval-jobs\nipaddr-2.2.0 not supported for interpreter python3.8
python38Packages.jabberbot: error: - ThrownError - hydra-eval-jobs\njabberbot-0.16 not supported for interpreter python3.8
python38Packages.jsonrpclib: error: - ThrownError - hydra-eval-jobs\njsonrpclib-0.1.7 not supported for interpreter python3.8
python38Packages.kaa-base: error: - ThrownError - hydra-eval-jobs\nkaa-base-0.99.2dev-384-2b73caca not supported for interpreter python3.8
python38Packages.kaa-metadata: error: - ThrownError - hydra-eval-jobs\nkaa-metadata-0.7.8dev-r4569-20111003 not supported for interpreter python3.8
python38Packages.koji: error: - ThrownError - hydra-eval-jobs\nkoji-1.14.3 not supported for interpreter python3.8
python38Packages.konfig: error: - ThrownError - hydra-eval-jobs\nkonfig-1.1 not supported for interpreter python3.8
python38Packages.ldaptor: error: - ThrownError - hydra-eval-jobs\nldaptor-19.1.0 not supported for interpreter python3.8
python38Packages.le: error: - ThrownError - hydra-eval-jobs\nle-1.4.29 not supported for interpreter python3.8
python38Packages.libnl-python: error: - ThrownError - hydra-eval-jobs\nlibnl not supported for interpreter python3.8
python38Packages.libplist: error: - ThrownError - hydra-eval-jobs\nlibplist not supported for interpreter python3.8
python38Packages.lightblue: error: - ThrownError - hydra-eval-jobs\nlightblue-0.4 not supported for interpreter python3.8
python38Packages.lpod: error: - ThrownError - hydra-eval-jobs\npython-lpod-1.1.7 not supported for interpreter python3.8
python38Packages.lsi: error: - ThrownError - hydra-eval-jobs\nlsi-0.4.0 not supported for interpreter python3.8
python38Packages.ludios_wpull: error: - ThrownError - hydra-eval-jobs\nludios_wpull-3.0.7 not supported for interpreter python3.8
python38Packages.lxc: error: - ThrownError - hydra-eval-jobs\npython-lxc-unstable-2016-08-25 not supported for interpreter python3.8
python38Packages.manifestparser: error: - ThrownError - hydra-eval-jobs\nmanifestparser-1.1 not supported for interpreter python3.8
python38Packages.mapsplotlib: error: - ThrownError - hydra-eval-jobs\nmapsplotlib-1.2.1 not supported for interpreter python3.8
python38Packages.marionette-harness: error: - ThrownError - hydra-eval-jobs\nmarionette-harness-5.0.0 not supported for interpreter python3.8
python38Packages.marionette_driver: error: - ThrownError - hydra-eval-jobs\nmarionette_driver-3.0.0 not supported for interpreter python3.8
python38Packages.marisa: error: - ThrownError - hydra-eval-jobs\nmarisa-1.3.40 not supported for interpreter python3.8
python38Packages.meliae: error: - ThrownError - hydra-eval-jobs\nmeliae-0.4.0 not supported for interpreter python3.8
python38Packages.metaphone: error: - ThrownError - hydra-eval-jobs\nmetaphone-0.6 not supported for interpreter python3.8
python38Packages.mezzanine: error: - ThrownError - hydra-eval-jobs\nMezzanine-4.3.1 not supported for interpreter python3.8
python38Packages.mixpanel: error: - ThrownError - hydra-eval-jobs\nmixpanel-4.5.0 not supported for interpreter python3.8
python38Packages.mmpython: error: - ThrownError - hydra-eval-jobs\nmmpython-0.4.10 not supported for interpreter python3.8
python38Packages.modestmaps: error: - ThrownError - hydra-eval-jobs\nModestMaps-1.4.7 not supported for interpreter python3.8
python38Packages.moinmoin: error: - ThrownError - hydra-eval-jobs\nmoinmoin-1.9.10 not supported for interpreter python3.8
python38Packages.mozinfo: error: - ThrownError - hydra-eval-jobs\nmozinfo-1.1.0 not supported for interpreter python3.8
python38Packages.mozlog: error: - ThrownError - hydra-eval-jobs\nmozlog-5.0 not supported for interpreter python3.8
python38Packages.mozterm: error: - ThrownError - hydra-eval-jobs\nmozterm-1.0.0 not supported for interpreter python3.8
python38Packages.mpd: error: - ThrownError - hydra-eval-jobs\npython-mpd-0.3.0 not supported for interpreter python3.8
python38Packages.mrbob: error: - ThrownError - hydra-eval-jobs\nmr-bob-0.1.2 not supported for interpreter python3.8
python38Packages.muttils: error: - ThrownError - hydra-eval-jobs\nmuttils-1.3 not supported for interpreter python3.8
python38Packages.mwlib: error: - ThrownError - hydra-eval-jobs\nmwlib-0.16.1 not supported for interpreter python3.8
python38Packages.mwlib-ext: error: - ThrownError - hydra-eval-jobs\nmwlib.ext-0.13.2 not supported for interpreter python3.8
python38Packages.namebench: error: - ThrownError - hydra-eval-jobs\nnamebench-1.3.1 not supported for interpreter python3.8
python38Packages.neuronpy: error: - ThrownError - hydra-eval-jobs\nneuronpy-0.1.6 not supported for interpreter python3.8
python38Packages.nevow: error: - ThrownError - hydra-eval-jobs\nNevow-0.14.5 not supported for interpreter python3.8
python38Packages.nitime: error: - ThrownError - hydra-eval-jobs\nnitime-0.8.1 not supported for interpreter python3.8
python38Packages.nitpick: error: - ThrownError - hydra-eval-jobs\nnitpick-1.1 not supported for interpreter python3.8
python38Packages.nixpart0: error: - ThrownError - hydra-eval-jobs\nnixpart-0.4.1 not supported for interpreter python3.8
python38Packages.nxt-python: error: - ThrownError - hydra-eval-jobs\nnxt-python-unstable-20160819 not supported for interpreter python3.8
python38Packages.opencv: error: - ThrownError - hydra-eval-jobs\nopencv not supported for interpreter python3.8
python38Packages.pagerduty: error: - ThrownError - hydra-eval-jobs\npagerduty-0.2.1 not supported for interpreter python3.8
python38Packages.pathlib: error: - ThrownError - hydra-eval-jobs\npathlib-1.0.1 not supported for interpreter python3.8
python38Packages.percol: error: - ThrownError - hydra-eval-jobs\npercol-0.2.1 not supported for interpreter python3.8
python38Packages.progressbar231: error: - ThrownError - hydra-eval-jobs\nprogressbar231-2.3.1 not supported for interpreter python3.8
python38Packages.pxml: error: - ThrownError - hydra-eval-jobs\npxml-0.2.13 not supported for interpreter python3.8
python38Packages.pyGtkGlade: error: - ThrownError - hydra-eval-jobs\npygtk-2.24.0 not supported for interpreter python3.8
python38Packages.pyPdf: error: - ThrownError - hydra-eval-jobs\npyPdf-1.13 not supported for interpreter python3.8
python38Packages.pyamf: error: - ThrownError - hydra-eval-jobs\nPyAMF-0.8.0 not supported for interpreter python3.8
python38Packages.pyblosxom: error: - ThrownError - hydra-eval-jobs\npyblosxom-1.5.3 not supported for interpreter python3.8
python38Packages.pycapnp: error: - ThrownError - hydra-eval-jobs\npycapnp-0.6.4 not supported for interpreter python3.8
python38Packages.pycarddav: error: - ThrownError - hydra-eval-jobs\npycarddav-0.7.0 not supported for interpreter python3.8
python38Packages.pycassa: error: - ThrownError - hydra-eval-jobs\npycassa-1.11.2 not supported for interpreter python3.8
python38Packages.pychart: error: - ThrownError - hydra-eval-jobs\npychart-1.39 not supported for interpreter python3.8
python38Packages.pycryptopp: error: - ThrownError - hydra-eval-jobs\npycryptopp-0.7.1.869544967005693312591928092448767568728501330214 not supported for interpreter python3.8
python38Packages.pycurl2: error: - ThrownError - hydra-eval-jobs\npycurl2-7.20.0 not supported for interpreter python3.8
python38Packages.pyechonest: error: - ThrownError - hydra-eval-jobs\npyechonest-9.0.0 not supported for interpreter python3.8
python38Packages.pyexcelerator: error: - ThrownError - hydra-eval-jobs\npyexcelerator-0.6.4.1 not supported for interpreter python3.8
python38Packages.pyexiv2: error: - ThrownError - hydra-eval-jobs\npyexiv2 not supported for interpreter python3.8
python38Packages.pygtk: error: - ThrownError - hydra-eval-jobs\npygtk-2.24.0 not supported for interpreter python3.8
python38Packages.pykickstart: error: - ThrownError - hydra-eval-jobs\npykickstart-1.99.39 not supported for interpreter python3.8
python38Packages.pylibgen: error: - ThrownError - hydra-eval-jobs\npylibgen is unmaintained upstreamed, and removed from nixpkgs
python38Packages.pymssql: error: - ThrownError - hydra-eval-jobs\npymssql has been abandoned upstream.
python38Packages.pync: error: - ThrownError - hydra-eval-jobs\npync-2.0.3 not supported for interpreter python3.8
python38Packages.pyobjc: error: - ThrownError - hydra-eval-jobs\npyobjc can only be built on Mac OS
python38Packages.pypoppler: error: - ThrownError - hydra-eval-jobs\npypoppler-0.12.2 not supported for interpreter python3.8
python38Packages.pyptlib: error: - ThrownError - hydra-eval-jobs\npyptlib-0.0.6 not supported for interpreter python3.8
python38Packages.pyreport: error: - ThrownError - hydra-eval-jobs\npyreport-0.3.4c not supported for interpreter python3.8
python38Packages.pysparse: error: - ThrownError - hydra-eval-jobs\npysparse-1.3-dev not supported for interpreter python3.8
python38Packages.pyspread: error: - ThrownError - hydra-eval-jobs\npyspread-1.99.4 not supported for interpreter python3.8
python38Packages.pysqlite: error: - ThrownError - hydra-eval-jobs\npysqlite-2.8.3 not supported for interpreter python3.8
python38Packages.pystringtemplate: error: - ThrownError - hydra-eval-jobs\nPyStringTemplate-3.2b1 not supported for interpreter python3.8
python38Packages.pysvn: error: - ThrownError - hydra-eval-jobs\npysvn-1.8.0 not supported for interpreter python3.8
python38Packages.python-otr: error: - ThrownError - hydra-eval-jobs\npython-otr-1.2.0 not supported for interpreter python3.8
python38Packages.python-sybase: error: - ThrownError - hydra-eval-jobs\npython-sybase-0.40pre2 not supported for interpreter python3.8
python38Packages.python-wifi: error: - ThrownError - hydra-eval-jobs\npython-wifi-0.6.1 not supported for interpreter python3.8
python38Packages.python2-pythondialog: error: - ThrownError - hydra-eval-jobs\npython2-pythondialog-3.5.1 not supported for interpreter python3.8
python38Packages.pythonIRClib: error: - ThrownError - hydra-eval-jobs\nirclib-0.4.8 not supported for interpreter python3.8
python38Packages.python_statsd: error: - ThrownError - hydra-eval-jobs\npython-statsd-2.1.0 not supported for interpreter python3.8
python38Packages.pythonmagick: error: - ThrownError - hydra-eval-jobs\npythonmagick-0.9.16 not supported for interpreter python3.8
python38Packages.pytorchWithCuda: error: - ThrownError - hydra-eval-jobs\nFailed to evaluate cudatoolkit-10.2.89: «unfree»: has an unfree license (‘unfree’)
python38Packages.pywinrm: error: - ThrownError - hydra-eval-jobs\npywinrm-0.4.1 not supported for interpreter python3.8
python38Packages.pyxml: error: - ThrownError - hydra-eval-jobs\nPyXML not supported for interpreter python3.8
python38Packages.qpid-python: error: - ThrownError - hydra-eval-jobs\nqpid-python-0.32 not supported for interpreter python3.8
python38Packages.qscintilla: error: - ThrownError - hydra-eval-jobs\nqscintilla not supported for interpreter python3.8
python38Packages.qscintilla-qt4: error: - ThrownError - hydra-eval-jobs\nqscintilla not supported for interpreter python3.8
python38Packages.qserve: error: - ThrownError - hydra-eval-jobs\nqserve-0.2.8 not supported for interpreter python3.8
python38Packages.recaptcha_client: error: - ThrownError - hydra-eval-jobs\nrecaptcha-client-1.0.6 not supported for interpreter python3.8
python38Packages.rhpl: error: - ThrownError - hydra-eval-jobs\nrhpl not supported for interpreter python3.8
python38Packages.rig: error: - ThrownError - hydra-eval-jobs\nrig-2.4.1 not supported for interpreter python3.8
python38Packages.robotframework-ride: error: - ThrownError - hydra-eval-jobs\nrobotframework-ride-1.2.3 not supported for interpreter python3.8
python38Packages.rpkg: error: - ThrownError - hydra-eval-jobs\nrpkg-1.50 not supported for interpreter python3.8
python38Packages.ruamel_ordereddict: error: - ThrownError - hydra-eval-jobs\nruamel.ordereddict-0.4.15 not supported for interpreter python3.8
python38Packages.sandboxlib: error: - ThrownError - hydra-eval-jobs\nsandboxlib-0.31 not supported for interpreter python3.8
python38Packages.semantic: error: - ThrownError - hydra-eval-jobs\nsemantic-1.0.3 not supported for interpreter python3.8
python38Packages.serversyncstorage: error: - ThrownError - hydra-eval-jobs\nserversyncstorage-1.6.14 not supported for interpreter python3.8
python38Packages.shouldbe: error: - ThrownError - hydra-eval-jobs\nshouldbe-0.1.2 not supported for interpreter python3.8
python38Packages.simpleai: error: - ThrownError - hydra-eval-jobs\nsimpleai-0.8.2 not supported for interpreter python3.8
python38Packages.simpleparse: error: - ThrownError - hydra-eval-jobs\nsimpleparse-2.2.2 not supported for interpreter python3.8
python38Packages.sipsimple: error: - ThrownError - hydra-eval-jobs\nsipsimple-3.4.2 not supported for interpreter python3.8
python38Packages.slowaes: error: - ThrownError - hydra-eval-jobs\nslowaes-0.1a1 not supported for interpreter python3.8
python38Packages.smmap2: error: - ThrownError - hydra-eval-jobs\nsmmap2 has been deprecated, use smmap instead.
python38Packages.snug: error: - ThrownError - hydra-eval-jobs\nsnug-1.3.4 not supported for interpreter python3.8
python38Packages.spambayes: error: - ThrownError - hydra-eval-jobs\nspambayes-1.1b3 not supported for interpreter python3.8
python38Packages.sqlite3dbm: error: - ThrownError - hydra-eval-jobs\nsqlite3dbm-0.1.4 not supported for interpreter python3.8
python38Packages.squaremap: error: - ThrownError - hydra-eval-jobs\nsquaremap-1.0.5 not supported for interpreter python3.8
python38Packages.stompclient: error: - ThrownError - hydra-eval-jobs\nstompclient-0.3.2 not supported for interpreter python3.8
python38Packages.subprocess32: error: - ThrownError - hydra-eval-jobs\nsubprocess32-3.5.4 not supported for interpreter python3.8
python38Packages.suds: error: - ThrownError - hydra-eval-jobs\nsuds-0.4 not supported for interpreter python3.8
python38Packages.svg2tikz: error: - ThrownError - hydra-eval-jobs\nsvg2tikz-1.0.0 not supported for interpreter python3.8
python38Packages.tarman: error: - ThrownError - hydra-eval-jobs\ntarman-0.1.3 not supported for interpreter python3.8
python38Packages.tensorflow: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.tensorflow-bin: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.14.0 not supported for interpreter python3.8
python38Packages.tensorflow-bin_1: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.14.0 not supported for interpreter python3.8
python38Packages.tensorflow-bin_2: error: - ThrownError - hydra-eval-jobs\ntensorflow-2.1.0 not supported for interpreter python3.8
python38Packages.tensorflow-build: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.tensorflow-build_1: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.tensorflowWithCuda: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.tensorflowWithoutCuda: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.tensorflow_1: error: - ThrownError - hydra-eval-jobs\ntensorflow-1.15.4 not supported for interpreter python3.8
python38Packages.thumbor: error: - ThrownError - hydra-eval-jobs\nthumbor-6.7.0 not supported for interpreter python3.8
python38Packages.thumborPexif: error: - ThrownError - hydra-eval-jobs\nthumbor-pexif-0.14.1 not supported for interpreter python3.8
python38Packages.tilestache: error: - ThrownError - hydra-eval-jobs\ntilestache-1.51.14 not supported for interpreter python3.8
python38Packages.topydo: error: - ThrownError - hydra-eval-jobs\npython3Packages.topydo was moved to topydo
python38Packages.trollius: error: - ThrownError - hydra-eval-jobs\ntrollius-2.2.post1 not supported for interpreter python3.8
python38Packages.ttystatus: error: - ThrownError - hydra-eval-jobs\nttystatus-0.23 not supported for interpreter python3.8
python38Packages.umemcache: error: - ThrownError - hydra-eval-jobs\numemcache-1.6.3 not supported for interpreter python3.8
python38Packages.web: error: - ThrownError - hydra-eval-jobs\nweb.py-0.61 not supported for interpreter python3.8
python38Packages.wptserve: error: - ThrownError - hydra-eval-jobs\nwptserve-3.0 not supported for interpreter python3.8
python38Packages.wxPython: error: - ThrownError - hydra-eval-jobs\nwxPython-3.0.2.0 not supported for interpreter python3.8
python38Packages.wxPython30: error: - ThrownError - hydra-eval-jobs\nwxPython-3.0.2.0 not supported for interpreter python3.8
python38Packages.xcaplib: error: - ThrownError - hydra-eval-jobs\npython-xcaplib-1.2.1 not supported for interpreter python3.8
python38Packages.xmpppy: error: - ThrownError - hydra-eval-jobs\nxmpp.py-0.5.0rc1 not supported for interpreter python3.8
python38Packages.yanc: error: - ThrownError - hydra-eval-jobs\nyanc-0.3.3 not supported for interpreter python3.8
python38Packages.yenc: error: - ThrownError - hydra-eval-jobs\nyenc-0.4.0 not supported for interpreter python3.8
python38Packages.yt: error: - ThrownError - hydra-eval-jobs\nyt-3.6.0 not supported for interpreter python3.8
python38Packages.zipfile36: error: - ThrownError - hydra-eval-jobs\nzipfile36-0.1.3 not supported for interpreter python3.8
python38Packages.zodb: error: - ThrownError - hydra-eval-jobs\nZODB-5.6.0 not supported for interpreter python3.8
qt-recordmydesktop: error: - ThrownError - hydra-eval-jobs\nqt-recordmydesktop has been removed from nixpkgs, as it's abandoned and uses deprecated libraries
qtpfsgui: error: - ThrownError - hydra-eval-jobs\nqtpfsgui is now luminanceHDR
quaternion-git: error: - ThrownError - hydra-eval-jobs\nquaternion-git has been removed in favor of the stable version 'quaternion'
qvim: error: - ThrownError - hydra-eval-jobs\nqvim has been removed.
rdf4store: error: - ThrownError - hydra-eval-jobs\nrdf4store has been removed from nixpkgs.
recordmydesktop: error: - ThrownError - hydra-eval-jobs\nrecordmydesktop has been removed from nixpkgs, as it's unmaintained and uses deprecated libraries
rfkill: error: - ThrownError - hydra-eval-jobs\nrfkill has been removed, as it's included in util-linux
rhc: error: - ThrownError - hydra-eval-jobs\nrhc was deprecated on 2019-04-09: abandoned by upstream.
riak-cs: error: - ThrownError - hydra-eval-jobs\nriak-cs is not maintained anymore
riot-desktop: error: - ThrownError - hydra-eval-jobs\nriot-desktop is now element-desktop!
riot-web: error: - ThrownError - hydra-eval-jobs\nriot-web is now element-web
rkt: error: - ThrownError - hydra-eval-jobs\nrkt was archived by upstream
rocm-runtime-ext: error: - ThrownError - hydra-eval-jobs\nrocm-runtime-ext has been removed, since its functionality was added to rocm-runtime
rssh: error: - ThrownError - hydra-eval-jobs\nrssh has been removed from nixpkgs: no upstream releases since 2012, several known CVEs
rubyMinimal: error: - ThrownError - hydra-eval-jobs\nrubyMinimal was removed due to being unused
rubyPackages_2_4: error: - ThrownError - hydra-eval-jobs\nrubyPackages_2_4 was deprecated in 2019-12: use a newer version of rubyPackages instead
ruby_2_0_0: error: - ThrownError - hydra-eval-jobs\nruby_2_0_0 was deprecated on 2018-02-13: use a newer version of ruby
ruby_2_1_0: error: - ThrownError - hydra-eval-jobs\nruby_2_1_0 was deprecated on 2018-02-13: use a newer version of ruby
ruby_2_2_9: error: - ThrownError - hydra-eval-jobs\nruby_2_2_9 was deprecated on 2018-02-13: use a newer version of ruby
ruby_2_3: error: - ThrownError - hydra-eval-jobs\nruby_2_3 was deprecated on 2019-09-06: use a newer version of ruby
ruby_2_3_6: error: - ThrownError - hydra-eval-jobs\nruby_2_3_6 was deprecated on 2018-02-13: use a newer version of ruby
ruby_2_4: error: - ThrownError - hydra-eval-jobs\nruby_2_4 was deprecated in 2019-12: use a newer version of ruby
ruby_2_4_3: error: - ThrownError - hydra-eval-jobs\nruby_2_4_3 was deprecated on 2018-02-13: use a newer version of ruby
ruby_2_5_0: error: - ThrownError - hydra-eval-jobs\nruby_2_5_0 was deprecated on 2018-02-13: use a newer version of ruby
rubygems: error: - ThrownError - hydra-eval-jobs\nrubygems was deprecated on 2016-03-02: rubygems is now bundled with ruby
samba3: error: - ThrownError - hydra-eval-jobs\nSamba 3 is discontinued, please switch to samba4
samba3_light: error: - ThrownError - hydra-eval-jobs\nSamba 3 is discontinued, please switch to samba4
sambaMaster: error: - ThrownError - hydra-eval-jobs\nsambaMaster was removed in 2019-09-13: outdated and no longer needed
sapic: error: - ThrownError - hydra-eval-jobs\nsapic was deprecated on 2019-1-19: sapic is bundled with 'tamarin-prover' now
sc2-headless: error: - ThrownError - hydra-eval-jobs\nYou must accept the Blizzard® Starcraft® II AI and Machine Learning License at\nhttps://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html\nby setting nixpkgs config option 'sc2-headless.accept_license = true;'\n
seeks: error: - ThrownError - hydra-eval-jobs\nseeks has been removed from nixpkgs, as it was unmaintained
seg3d: error: - ThrownError - hydra-eval-jobs\nseg3d has been removed from nixpkgs (2019-11-10)
sky: error: - ThrownError - hydra-eval-jobs\nsky has been removed from nixpkgs (2020-09-16)
skydive: error: - ThrownError - hydra-eval-jobs\nskydive has been removed from nixpkgs (2019-09-10)
skype_call_recorder: error: - ThrownError - hydra-eval-jobs\nskype_call_recorder has been removed from nixpkgs, because it stopped working when classic Skype was retired.
slim: error: - ThrownError - hydra-eval-jobs\nslim has been removed. Please use a different display-manager
slimThemes: error: - ThrownError - hydra-eval-jobs\nslimThemes has been removed because slim has been also
smugline: error: - ThrownError - hydra-eval-jobs\nsmugline has been removed from nixpkgs, as it's unmaintained and depends on deprecated libraries.
spidermonkey_52: error: - ThrownError - hydra-eval-jobs\nspidermonkey_52 has been removed. Please use spidermonkey_60 instead.
sqldeveloper_18: error: - ThrownError - hydra-eval-jobs\nsqldeveloper_18 is not maintained anymore!
stanchion: error: - ThrownError - hydra-eval-jobs\nStanchion was part of riak-cs which is not maintained anymore
sundials_3: error: - ThrownError - hydra-eval-jobs\nsundials_3 was removed in 2020-02. outdated and no longer needed
sup: error: - ThrownError - hydra-eval-jobs\nsup was deprecated on 2019-09-10: abandoned by upstream
swfdec: error: - ThrownError - hydra-eval-jobs\nswfdec has been removed as broken and unmaintained.
systemd-cryptsetup-generator: error: - ThrownError - hydra-eval-jobs\nsystemd-cryptsetup-generator is now included in the systemd package
systemd_with_lvm2: error: - ThrownError - hydra-eval-jobs\nsystemd_with_lvm2 is obsolete, enabled by default via the lvm module
telepathy-qt: error: - ThrownError - hydra-eval-jobs\ntelepathy-qt no longer supports Qt 4. Please use libsForQt5.telepathy instead.
telepathy_qt: error: - ThrownError - hydra-eval-jobs\ntelepathy-qt no longer supports Qt 4. Please use libsForQt5.telepathy instead.
testdisk-photorec: error: - ThrownError - hydra-eval-jobs\ntestdisk-photorec: This package was a duplicate, please use testdisk or testdisk-qt instead
tor-browser-bundle: error: - ThrownError - hydra-eval-jobs\ntor-browser-bundle was removed because it was out of date and inadequately maintained. Please use tor-browser-bundle-bin instead. See #77452.
tor-browser-unwrapped: error: - ThrownError - hydra-eval-jobs\ntor-browser-unwrapped was removed because it was out of date and inadequately maintained. Please use tor-browser-bundle-bin instead. See #77452.
torch: error: - ThrownError - hydra-eval-jobs\ntorch has been removed, as the upstream project has been abandoned
torch-hdf5: error: - ThrownError - hydra-eval-jobs\ntorch-hdf5 has been removed, as the upstream project has been abandoned
torch-repl: error: - ThrownError - hydra-eval-jobs\ntorch-repl has been removed, as the upstream project has been abandoned
torchPackages: error: - ThrownError - hydra-eval-jobs\ntorchPackages has been removed, as the upstream project has been abandoned
transcribe: error: - ThrownError - hydra-eval-jobs\ntranscribe has been removed after being marked a broken for over a year
transporter: error: - ThrownError - hydra-eval-jobs\ntransporter has been removed. It was archived upstream, so it's considered abandoned.
trilium: error: - ThrownError - hydra-eval-jobs\ntrilium has been removed. Please use trilium-desktop instead.
uzbl: error: - ThrownError - hydra-eval-jobs\nuzbl has been removed from nixpkgs, as it's unmaintained and uses insecure libraries
v8_3_16_14: error: - ThrownError - hydra-eval-jobs\nv8_3_16_14 was removed in 2019-11-01: no longer referenced by other packages
valadoc: error: - ThrownError - hydra-eval-jobs\nvaladoc was deprecated on 2019-10-10: valadoc was merged into vala 0.38
vimPlugins.gist-vim: error: - ThrownError - hydra-eval-jobs\ngist-vim was renamed to vim-gist on 2020-03-27. Please update to vim-gist.
vimPlugins.nvim-lsp: error: - ThrownError - hydra-eval-jobs\nnvim-lsp was renamed to nvim-lspconfig on 2020-08-31. Please update to nvim-lspconfig.
vimPlugins.vim-jade: error: - ThrownError - hydra-eval-jobs\nvim-jade was renamed to vim-pug on 2020-03-27. Please update to vim-pug.
vimPlugins.vundle: error: - ThrownError - hydra-eval-jobs\nvundle was renamed to Vundle-vim on 2020-03-27. Please update to Vundle-vim.
vimPlugins.youcompleteme: error: - ThrownError - hydra-eval-jobs\nyoucompleteme was renamed to YouCompleteMe on 2020-03-27. Please update to YouCompleteMe.
vimprobable2: error: - ThrownError - hydra-eval-jobs\nvimprobable2 has been removed from nixpkgs. It relied on webkitgtk24x that has been removed.
vimprobable2-unwrapped: error: - ThrownError - hydra-eval-jobs\nvimprobable2 has been removed from nixpkgs. It relied on webkitgtk24x that has been removed.
way-cooler: error: - ThrownError - hydra-eval-jobs\nway-cooler is abandoned by its author: https://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html
webkitgtk24x-gtk2: error: - ThrownError - hydra-eval-jobs\nwebkitgtk24x-gtk2 has been removed because it's insecure. Please use webkitgtk.
webkitgtk24x-gtk3: error: - ThrownError - hydra-eval-jobs\nwebkitgtk24x-gtk3 has been removed because it's insecure. Please use webkitgtk.
winstone: error: - ThrownError - hydra-eval-jobs\nWinstone is not supported anymore. Alternatives are Jetty or Tomcat.
winswitch: error: - ThrownError - hydra-eval-jobs\nwinswitch has been removed from nixpkgs.
wireshark-gtk: error: - ThrownError - hydra-eval-jobs\nwireshark-gtk is not supported anymore. Use wireshark-qt or wireshark-cli instead.
wtk: error: - AssertionError - hydra-eval-jobs\nat: (3:1) in file: /home/infinisil/src/nixpkgs/pkgs/development/libraries/wtk/default.nix\n\n     2| \n     3| assert stdenv.hostPlatform.system == "i686-linux";\n      | ^\n     4| \n\nassertion '((stdenv).hostPlatform.system == "i686-linux")' failed at
xara: error: - ThrownError - hydra-eval-jobs\nxara has been removed from nixpkgs. Unmaintained since 2006
xbmc-retroarch-advanced-launchers: error: - AssertionError - hydra-eval-jobs\nat: (3:1) in file: /home/infinisil/src/nixpkgs/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix\n\n     2| \n     3| assert cores != [];\n      | ^\n     4| \n\nassertion '(cores != [ ])' failed at
xf86_input_mtrack: error: - ThrownError - hydra-eval-jobs\nxf86_input_mtrack has been removed from nixpkgs as it hasn't been maintainedand is broken. Working alternatives are libinput and synaptics.
xf86_input_multitouch: error: - ThrownError - hydra-eval-jobs\nxf86_input_multitouch has been removed from nixpkgs.
xfce.gtk-xfce-engine: error: - ThrownError - hydra-eval-jobs\ndeprecated 2019-09-17: Xfce 4.14 deprecated gtk-xfce-engine
xfce.libxfcegui4: error: - ThrownError - hydra-eval-jobs\nlibxfcegui4 is the deprecated Xfce GUI library. It has been superseded by the libxfce4ui library
xfce.xfce4-dict-plugin: error: - ThrownError - hydra-eval-jobs\ndeprecated 2020-04-19: xfce4-dict-plugin is now part of xfce4-dict.
xfce.xfce4-mixer: error: - ThrownError - hydra-eval-jobs\ndeprecated 2019-08-18: obsoleted by xfce4-pulseaudio-plugin
xfce.xfce4-mixer-pulse: error: - ThrownError - hydra-eval-jobs\ndeprecated 2019-08-18: obsoleted by xfce4-pulseaudio-plugin
xfce.xfce4mixer: error: - ThrownError - hydra-eval-jobs\ndeprecated 2019-08-18: obsoleted by xfce4-pulseaudio-plugin
xfce.xfce4mixer_pulse: error: - ThrownError - hydra-eval-jobs\ndeprecated 2019-08-18: obsoleted by xfce4-pulseaudio-plugin
xfce4-12: error: - ThrownError - hydra-eval-jobs\nxfce4-12 has been replaced by xfce4-14
ytop: error: - ThrownError - hydra-eval-jobs\nytop has been abandoned by upstream. Consider switching to bottom instead
zabbix44: error: - ThrownError - hydra-eval-jobs\nzabbix44: Zabbix 4.4 is end of life, see https://www.zabbix.com/documentation/current/manual/installation/upgrade_notes_500 for details on upgrading to Zabbix 5.0.
zeromq3: error: - ThrownError - hydra-eval-jobs\nzeromq3 has been deprecated by zeromq4.
```
These are mostly errors about removed packages or python package errors about unsupported interpreters.

I think this is fine
