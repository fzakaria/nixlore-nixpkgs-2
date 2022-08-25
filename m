From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt_9: init at 9.0.0
Date: Thu, 25 Aug 2022 19:42:51 +0000
Message-ID: <187482.c1227687628@nixpkgs.nixlore.dev>
In-Reply-To: <187482@nixpkgs.nixlore.dev>
References: <187482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187482#issuecomment-1227687628
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comment. I updated the commit as per your suggestion to `fmt_latest`.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fmt_latest

I tried also `fmt_8` -> `fmt_latest` and did a nixpkgs-review, but many packages would become broken (it may look similar for `fmt_7`). So I think it must be done gradually and per package:
```
3 packages marked as broken and skipped:
libsForQt512.plasma-vault libsForQt514.plasma-vault lizardfs

51 packages failed to build:
contour cryfs gerbera gnss-sdr gnuradio gnuradioMinimal gnuradio3_9Packages.gnuradio hal-hardware-analyzer irods irods-icommands kodi kodi-gbm kodi-wayland kodiPackages.a4ksubtitles kodiPackages.archive_tool kodiPackages.iagl kodiPackages.inputstream-adaptive kodiPackages.inputstream-ffmpegdirect kodiPackages.inputstream-rtmp kodiPackages.invidious kodiPackages.joystick kodiPackages.kodi-platform kodiPackages.libretro kodiPackages.libretro-genplus kodiPackages.libretro-mgba kodiPackages.libretro-snes9x kodiPackages.netflix kodiPackages.pvr-hdhomerun kodiPackages.pvr-hts kodiPackages.pvr-iptvsimple kodiPackages.steam-controller kodiPackages.vfs-libarchive kodiPackages.vfs-sftp libsForQt5.plasma-vault openroad python310Packages.qiskit python310Packages.qiskit-aer python310Packages.qiskit-finance python310Packages.qiskit-ibmq-provider python310Packages.qiskit-ignis python310Packages.qiskit-nature python310Packages.qiskit-optimization python39Packages.qiskit python39Packages.qiskit-aer python39Packages.qiskit-finance python39Packages.qiskit-ibmq-provider python39Packages.qiskit-ignis python39Packages.qiskit-nature python39Packages.qiskit-optimization vowpal-wabbit waybar

27 packages built:
ananicy-cpp bear cherrytree coeurl dwarfs easyeffects far2l fmt_latest folly furnace mariadb_107 mariadb_108 micromamba mtxclient nheko nrfutil pc-ble-driver pynitrokey python310Packages.pc-ble-driver-py python310Packages.vowpalwabbit python39Packages.pc-ble-driver-py python39Packages.vowpalwabbit spdlog wasmedge wdt yuzu-early-access yuzu-mainline
```
Should `fmt_latest` and the possible bumps fmt_x -> fmt_latest in various packages be backported to 22.05?
