From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkvtoolnix: 53.0.0 -> 55.0.0
Date: Sun, 14 Mar 2021 11:07:37 +0000
Message-ID: <116296.c798887819@nixpkgs.nixlore.dev>
In-Reply-To: <116296@nixpkgs.nixlore.dev>
References: <116296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116296#issuecomment-798887819
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116296` at 6cd0ab08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt514.elisa

  1 package failed to build (new failures):

- obs-ndi <https://gist.github.com/e6d37cef8686583cac194c6791e7ccff>

  8 packages skipped due to time constraints:

- liblinphone
- libsForQt5.elisa (libsForQt515.elisa ,plasma5Packages.elisa)
- linphone
- megaglest
- minitube
- reaper
- strawberry
- vlc (vlc_qt5)

  22 packages built successfully:

- gerbera <https://gist.github.com/541064d3ef10c023a7f7d78626471811>
- libebml <https://gist.github.com/4af44510d79019f0df500713f3884311>
- libmatroska <https://gist.github.com/9f1f81b4bd54f30267998656174ae92c>
- libsForQt5.phonon-backend-vlc <https://gist.github.com/ef73537e9148acc4002d60b497db5164> (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc <https://gist.github.com/7ea9c1332b30731d2943e066f6f04da7>
- libsForQt514.phonon-backend-vlc <https://gist.github.com/4dc25012d5aaba9eb851a9397f634161>
- libvlc <https://gist.github.com/ae8507d3118100cc1ea293907ff1ec76>
- mediastreamer <https://gist.github.com/cb6ad2145e7d7673e52ea013a3fe4e69>
- mediastreamer-openh264 <https://gist.github.com/e053ebe924e707d1f75fe7b0de7d8a6d>
- mkvtoolnix <https://gist.github.com/70a8c7c757f03ad6a62adbad4c1d4bbc>
- mkvtoolnix-cli <https://gist.github.com/3ac05a73f854eb74b0e90ca1bece9c31>
- mpvScripts.convert <https://gist.github.com/810af6511fbb2fc5c9c6e4f2d916e559>
- msilbc <https://gist.github.com/ec8eefe731872d8842f6ecd0703e6c62>
- obs-gstreamer <https://gist.github.com/ae0464a02128984f67e32f6b955625c0>
- obs-move-transition <https://gist.github.com/a1360f6fa6146fc35c8563e8fda27712>
- obs-studio <https://gist.github.com/76ee7e6a71e41da3c112a13bd4573dd7>
- obs-v4l2sink <https://gist.github.com/9db039c116befff93ccb00d3e061eb7a>
- obs-wlrobs <https://gist.github.com/f81878a52ca4684a142dcd0ba3a74e19>
- pympress <https://gist.github.com/a735f93e88c77c0332306addd3774f5e>
- python38Packages.python-vlc <https://gist.github.com/92c66deb78893b2fb7537e3bc8a6c6a3>
- python39Packages.python-vlc <https://gist.github.com/7b535de410f95ce4f5ab60a7e8a7cd7d>
- tribler <https://gist.github.com/e6f94ef361674d2bd13a29331f77be9d>

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

qt5.wrapQtAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/mkvtoolnix/default.nix:30:3:
```
   |
30 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/video/mkvtoolnix/default.nix:37:3:
```
   |
37 |   buildPhase   = "drake -j $NIX_BUILD_CORES";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/mkvtoolnix/default.nix:38:3:
```
   |
38 |   installPhase = "drake install -j $NIX_BUILD_CORES";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/mkvtoolnix/default.nix:64:5:
```
   |
64 |     license     = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libebml/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmatroska/default.nix:27:5:
```
   |
27 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 116296` at 6cd0ab08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt514.elisa
- obs-ndi

  5 packages skipped due to time constraints:

- liblinphone
- linphone
- megaglest
- strawberry
- vlc (vlc_qt5)

  18 packages built successfully:

- gerbera <https://gist.github.com/f1990c2bf38ff9fe06cdb9e6adc6a0fd>
- libebml <https://gist.github.com/456c47bbb86acc18e6c0f3623471dcc7>
- libmatroska <https://gist.github.com/1f73f3388bf71215caa2b97ee0b2cdce>
- libsForQt5.elisa <https://gist.github.com/eb68e0e543c0b20797df9f5616058f25> (libsForQt515.elisa ,plasma5Packages.elisa)
- libsForQt5.phonon-backend-vlc <https://gist.github.com/b5d213cbae82319d8841312c5c0584fd> (libsForQt515.phonon-backend-vlc ,plasma5Packages.phonon-backend-vlc)
- libsForQt512.phonon-backend-vlc <https://gist.github.com/f21e71c646ad1e4fa98edd6abac3ecfb>
- libsForQt514.phonon-backend-vlc <https://gist.github.com/25a82e502fd67f7a8f710db4079cf482>
- libvlc <https://gist.github.com/b7cf10864d64f4e3ca5120f6169e016c>
- mediastreamer <https://gist.github.com/5655d37e3ae4e7ceaa399bcb320cc06b>
- mediastreamer-openh264 <https://gist.github.com/ab816269155c0fdf83947424c32fbdf8>
- minitube <https://gist.github.com/60c383fe1cfd05f34e158fadf8afcf11>
- mkvtoolnix <https://gist.github.com/302f69929ae0fd71ccf1ece9f8ef0b8c>
- mkvtoolnix-cli <https://gist.github.com/f70fa617be0a13f8d7d7317820d310f2>
- msilbc <https://gist.github.com/a5951a68833db7866e53fd951e922546>
- pympress <https://gist.github.com/84150669b32fcde18c2b2cb64c1341e8>
- python38Packages.python-vlc <https://gist.github.com/5ea9d6dcf7361fe68ee5a02df6e91e6d>
- python39Packages.python-vlc <https://gist.github.com/586f8c2c041710d2472921c970933dc0>
- tribler <https://gist.github.com/18e0140ca44fcf64fe5bfd5aea5f1bf5>

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

qt5.wrapQtAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/mkvtoolnix/default.nix:30:3:
```
   |
30 |   buildInputs = [
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/video/mkvtoolnix/default.nix:37:3:
```
   |
37 |   buildPhase   = "drake -j $NIX_BUILD_CORES";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/mkvtoolnix/default.nix:38:3:
```
   |
38 |   installPhase = "drake install -j $NIX_BUILD_CORES";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/mkvtoolnix/default.nix:64:5:
```
   |
64 |     license     = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libebml/default.nix:24:5:
```
   |
24 |     license = licenses.lgpl21;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmatroska/default.nix:27:5:
```
   |
27 |     license = licenses.lgpl21;
   |     ^
```
