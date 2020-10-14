From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binary cache not reachable, but grub is still updated
Date: Wed, 14 Oct 2020 01:29:18 +0000
Message-ID: <100995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100995
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

i don't think that should happen

```
[root@gaming:~]# nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz boot
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 308 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 520 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1173 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2331 ms
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building Nix...
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 268 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 573 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1412 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2434 ms
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 261 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 552 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1400 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2312 ms
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 276 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 502 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1037 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2139 ms
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building the system configuration...
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 288 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 600 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1060 ms
warning: unable to download 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2313 ms
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
trace: warning: The option `i18n.consoleKeyMap' defined in `/root/nixos/services/localization.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/root/nixos/services/localization.nix' has been renamed to `console.font'.
warning: unable to download 'https://github.com/athas/nixpkgs/archive/f92a2a9b69eba9909d25ffaab6ded4d6f0f4efad.tar.gz': Couldn't resolve host name (6); retrying in 285 ms
warning: unable to download 'https://github.com/athas/nixpkgs/archive/f92a2a9b69eba9909d25ffaab6ded4d6f0f4efad.tar.gz': Couldn't resolve host name (6); retrying in 701 ms
warning: unable to download 'https://github.com/athas/nixpkgs/archive/f92a2a9b69eba9909d25ffaab6ded4d6f0f4efad.tar.gz': Couldn't resolve host name (6); retrying in 1156 ms
warning: unable to download 'https://github.com/athas/nixpkgs/archive/f92a2a9b69eba9909d25ffaab6ded4d6f0f4efad.tar.gz': Couldn't resolve host name (6); retrying in 2417 ms
warning: warning: unable to download 'https://github.com/athas/nixpkgs/archive/f92a2a9b69eba9909d25ffaab6ded4d6f0f4efad.tar.gz': Couldn't resolve host name (6); using cached result
updating GRUB 2 menu...

[root@gaming:~]# nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz boot
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building Nix...
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building the system configuration...
warning: Nix search path entry 'https://github.com/nixos/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
trace: warning: The option `i18n.consoleKeyMap' defined in `/root/nixos/services/localization.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/root/nixos/services/localization.nix' has been renamed to `console.font'.
updating GRUB 2 menu...


[root@gaming:~]# nixos-rebuild -I nixpkgs=https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz boot
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 272 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 684 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1053 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2369 ms
warning: Nix search path entry 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building Nix...
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 295 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 608 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1252 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2793 ms
warning: Nix search path entry 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 270 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 618 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1073 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2226 ms
warning: Nix search path entry 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 275 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 649 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1362 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2231 ms
warning: Nix search path entry 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
building the system configuration...
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 328 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 552 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 1118 ms
warning: unable to download 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz': Couldn't resolve host name (6); retrying in 2676 ms
warning: Nix search path entry 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' cannot be downloaded, ignoring
trace: warning: The option `i18n.consoleKeyMap' defined in `/root/nixos/services/localization.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/root/nixos/services/localization.nix' has been renamed to `console.font'.
updating GRUB 2 menu...


/build/jdk8u-jdk8u265-ga/jdk/src/share/native/sun/awt/image/awt_parseImage.c:704:9: note: in expansion of macro 'SAFE_TO_ALLOC_2'
  704 |     if (SAFE_TO_ALLOC_2(hintP->numChans, sizeof(int))) {
      |         ^~~~~~~~~~~~~~~
rm /dev/shm/1f3c2-1f3fd.png
mkbitmap -g -s 1 -f 10 -o /dev/shm/1f3c2-1f3fd.pgm /dev/shm/1f3c2-1f3fd.bmp
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
rm /dev/shm/1f3c2-1f3fd.bmp
potrace --flat -s --height 2048pt --width 2048pt -o build/svg-bw/1f3c2-1f3fd.svg /dev/shm/1f3c2-1f3fd.pgm
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
rm /dev/shm/1f3c2-1f3fd.pgm
inkscape -w 1000 -h 1000 -z -e /dev/shm/1f3c2-1f3fe.png build/staging/1f3c2-1f3fe.svg
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
cc1: warning: command line option '-std=gnu++98' is valid for C++/ObjC++ but not for C
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: tug.org
error: cannot download updmap-map.tar.xz from any mirror
builder for '/nix/store/8nrfm2byn7w5wq53gqjz12fb189f4nxl-updmap-map.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/j51qvzmczfkajsv3fvhlznlbiiqkn2b8-texlive-updmap-map-2019.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hr4l9hkfcybhb2csxz082qzn03dvfs7l-texlive-combined-2019.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kani2knbrcf9c8hg353cvw3z3gk9140i-asciidoc-8.6.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i79rcvpysfwcrh0qcpim34871bxwa8wm-gnome-shell-3.36.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lskq42jn7vr0c2vikw0p693si5xy3mb5-gnome-session-3.36.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pb25nxh5wczl2w3ywl8jfjc3hdrxfpdl-pantheon.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ldcvwqjs5z4az1baj2j2wchs7j8zd5f3-elementary-session-settings-unstable-2020-07-06.drv': 1 dependencies couldn't be built
```

**Steps To Reproduce**

1. nixos-rebuild without network

**Expected behavior**

don't alter the system in case of errors

**`nix-env --version` output** nix-env (Nix) 2.3.7


**Additional context**

Add any other context about the problem here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100995
