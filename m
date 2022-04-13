From: "ipvych" <ipvych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser crashes on file dialog
Date: Wed, 13 Apr 2022 12:55:35 +0000
Message-ID: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484
X-GitHub-Login: ipvych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Opening file picker in qutebrowser crashes it with
```console
(python3.9:237842): GLib-GIO-ERROR **: 15:44:11.748: No GSettings schemas are installed on the system
```### Steps To Reproduce
1. `qutebrowser -T`
2. `:open https://viljamis.com/filetest/`
3. Click on `Choose file`

### Expected behavior
qutebrowser should not crash and show GTK file picker.

### Additional context
This appears to be similar to #161399, but trying to do the same fix I tried in #162089 does not seem to solve this issue.

### Notify maintainers

@jagajaga @rnhmjoj @ebzzry @dotlambda

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0-zen1, NixOS, 22.05 (Quokka), 22.05.20220406.b6966d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/gyzqxklnmyzl773qpqylnfvhg6gimyad-source`
```
```console
> qutebrowser -T --version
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

Style: Adwaita::Style
Platform plugin: xcb
OpenGL: Intel, 4.6 (Compatibility Profile) Mesa 21.3.8
Platform: Linux-5.17.0-zen1-x86_64-with-glibc2.34, 64bit
Linux distribution: NixOS 22.05 (Quokka) (nixos)
Frozen: False
Imported from /nix/store/n6igivhh4ly81khcmldpglph8vpq5lff-qutebrowser-2.5.0/lib/python3.9/site-packages/qutebrowser
Using Python from /nix/store/9px00aaqzb6n5p03i9wd8rx3msg95y9r-python3-3.9.11/bin/python3.9
Qt library executable path: /nix/store/p1aapf3rsdw6xvj557as4694l78zd1hc-qtbase-5.15.3/libexec, data path: /nix/store/p1aapf3rsdw6xvj557as4694l78zd1hc-qtbase-5.15.3

Paths:
cache: /tmp/qutebrowser-basedir-25nfm2h_/cache
config: /tmp/qutebrowser-basedir-25nfm2h_/config
data: /tmp/qutebrowser-basedir-25nfm2h_/data
runtime: /tmp/qutebrowser-basedir-25nfm2h_/runtime

Autoconfig loaded: yes
Config.py: no config.py was loaded
Uptime: 0:00:00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168484
