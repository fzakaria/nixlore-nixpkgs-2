From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Sat, 12 Jun 2021 19:24:03 +0000
Message-ID: <126688.c860097812@nixpkgs.nixlore.dev>
In-Reply-To: <126688@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#issuecomment-860097812
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126688` at 9df243df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- airtame
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- globalplatform
- gnash
- gnuradio3_7Packages.gsm
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- jboss
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- odpdown
- opentsdb
- pig
- spark
- staruml

  4 packages failed to build:

- gnokii <https://gist.github.com/88ad15c38fff12955668c8ac25336557>
- libsForQt512.kauth <https://gist.github.com/a22d02dfbfa324b52206fc6723c2b6d0>
- moneyplex <https://gist.github.com/4093a30a3380e97db209c805ad01778a>
- termius <https://gist.github.com/8d879b2c4bf423abef879c0d6f50c3e3>

  2135 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- R
- Sylk
- abcl
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aeon
- aerc
- ...

  59 packages built successfully:

- accountsservice
- appgate-sdp
- azuredatastudio
- chromedriver
- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_9
- encryptr
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome2.GConf
- gnome2.gnome_vfs
- gnome2.libgnome
- gnupg (gnupg22)
- gpgme
- hexio
- jdk (jdk16 ,jre ,openjdk ,openjdk16)
- libblockdev
- libproxy
- libsForQt5.kauth (libsForQt515.kauth ,plasma5Packages.kauth)
- libsForQt5.kbookmarks (libsForQt515.kbookmarks ,plasma5Packages.kbookmarks)
- libsForQt5.kconfigwidgets (libsForQt515.kconfigwidgets ,plasma5Packages.kconfigwidgets)
- libsForQt5.kiconthemes (libsForQt515.kiconthemes ,plasma5Packages.kiconthemes)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kxmlgui (libsForQt515.kxmlgui ,plasma5Packages.kxmlgui)
- libsForQt5.polkit-qt (libsForQt515.polkit-qt ,plasma5Packages.polkit-qt)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt512.polkit-qt
- libsForQt512.qgpgme
- libsForQt514.kauth
- libsForQt514.kbookmarks
- libsForQt514.kconfigwidgets
- libsForQt514.kiconthemes
- libsForQt514.ktextwidgets
- libsForQt514.kwallet
- libsForQt514.kxmlgui
- libsForQt514.polkit-qt
- libsForQt514.qgpgme
- maven (maven3)
- modemmanager
- networkmanager
- networkmanager_dmenu
- nice-dcv-client
- open-ecard
- pantheon.elementary-default-settings
- pcsclite
- perl532Packages.pcscperl
- polkit
- python38Packages.pyscard
- python38Packages.xapp
- sweep-visualizer
- teams
- vivaldi
- volume_key
- vscode

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/polkit/default.nix:98:3:
```
   |
98 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/polkit/default.nix:110:5:
```
    |
110 |     license = licenses.gpl2;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
