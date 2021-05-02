From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libsForQt5.quazip: 0.9.1 -> 1.1
Date: Sun, 02 May 2021 11:27:43 +0000
Message-ID: <121463.c830794275@nixpkgs.nixlore.dev>
In-Reply-To: <121463@nixpkgs.nixlore.dev>
References: <121463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121463#issuecomment-830794275
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121463` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ideamaker
- screencloud

  10 packages built:

- gmic-qt-krita
- keepassxc
- krita
- libsForQt5.quazip (libsForQt515.quazip ,plasma5Packages.quazip)
- libsForQt512.quazip
- libsForQt514.quazip
- nomacs
- openboard
- qmapshack
- teamspeak_client

I tried nomacs and it's zip functionality (or at least, I tried to ensure I used that). Everything seems to work fine for nomacs.

Other checks:

- [x] keepassxc: runs and opens password database
- [x] gmic_krita_qt: runs, gives warning that don't appear to be related to quazip
- [x] krita: runs, crashes with segfault on shutdown (probably unrelated though?)
- [x] qmapshack: runs
- [ ] teamspeak_client: ./results/teamspeak_client/bin/ts3client: error while loading shared libraries: /nix/store/fw6542lhdfyzhkwn9d41q53gavnvmglw-quazip-1.1/lib/libquazip5.so: cannot open shared object file: No such file or directory -> should be `libquazip1-qt5.so`

Crash log krita (shutdown crash)
```
[nix-shell:~/.cache/nixpkgs-review/pr-121463]$ ./results/krita/bin/krita
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
QObject::startTimer: Timers cannot have negative intervals
/nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/krita-python-libs/krita added to PYTHONPATH
QLayout: Attempting to add QLayout "" to QWidget "", which already has a layout
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
Segmentation fault (core dumped)
```
