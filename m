From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser can't find shipped userscripts
Date: Tue, 12 Apr 2022 07:28:13 +0000
Message-ID: <168363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168363
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qutebrowser can't find userscripts in `${pkgs.qutebrowser}/share/qutebrowser/userscripts/`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `qutebrowser -T`
2. `:spawn --userscript view_in_mpv`
3. `ERROR: Userscript 'view_in_mpv' not found in userscript directories '/tmp/qutebrowser-basedir-s14o1c7j/data/userscripts', '/tmp/qutebrowser-basedir-s14o1c7j/data/userscripts', '/tmp/qutebrowser-basedir-s14o1c7j/config/userscripts'`

### Expected behavior
Should search for userscripts also in  `${pkgs.qutebrowser}/share/qutebrowser/userscripts/`

### Additional context
This might have broken from v2.4.0 -> 2.5.0, but not sure.
Workaround is configuring qutebrowser with home-manager, and launching `"${pkgs.qutebrowser}/share/qutebrowser/userscripts/${script}"`

### Notify maintainers
@jagajaga @rnhmjoj @ebzzry @dotlambda

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220406.b6966d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
❯ qutebrowser -T --version
         ______     ,,
    ,.-"`      | ,-` |
  .^           ||    |
 /    ,-*^|    ||    |
;    /    |    ||    ;-*```^*.
;   ;     |    |;,-*`         \
|   |     |  ,-*`    ,-"""\    \
|    \   ,-"`    ,-^`|     \    |
 \    `^^    ,-;|    |     ;    |
  *;     ,-*`  ||    |     /   ;;
    `^^`` |    ||    |   ,^    /
          |    ||    `^^`    ,^
          |  _,"|        _,-"
          -*`   ****"""``

qutebrowser v2.5.0
Git commit:
Backend: QtWebEngine 5.15.8, based on Chromium 87.0.4280.144
Qt: 5.15.3

CPython: 3.9.11
PyQt: 5.15.4

sip: 6.5.1
colorama: no
jinja2: 3.0.3
pygments: 2.11.2
yaml: 6.0
adblock: 0.5.2
PyQt5.QtWebEngineWidgets: yes
PyQt5.QtWebEngine: 5.15.4
PyQt5.QtWebKitWidgets: no
pdf.js: 2.8.335 (/nix/store/z5n6n43w80lh2p2pfp694q38chlrmnl0-pdfjs-2.8.335/build/pdf.js)
sqlite: 3.38.1
QtNetwork SSL: OpenSSL 1.1.1n  15 Mar 2022

Style: QFusionStyle
Platform plugin: xcb
OpenGL: NVIDIA Corporation, 4.6.0 NVIDIA 510.60.02
Platform: Linux-5.17.1-x86_64-with-glibc2.34, 64bit
Linux distribution: NixOS 22.05 (Quokka) (nixos)
Frozen: False
Imported from /nix/store/n6igivhh4ly81khcmldpglph8vpq5lff-qutebrowser-2.5.0/lib/python3.9/site-packages/qutebrowser
Using Python from /nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/bin/python3.9
Qt library executable path: /nix/store/p1aapf3rsdw6xvj557as4694l78zd1hc-qtbase-5.15.3/libexec, data path: /nix/store/p1aapf3rsdw6xvj557as4694l78zd1hc-qtbase-5.15.3

Paths:
cache: /tmp/qutebrowser-basedir-30rgq892/cache
config: /tmp/qutebrowser-basedir-30rgq892/config
data: /tmp/qutebrowser-basedir-30rgq892/data
runtime: /tmp/qutebrowser-basedir-30rgq892/runtime

Autoconfig loaded: yes
Config.py: no config.py was loaded
Uptime: 0:00:00
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168363
