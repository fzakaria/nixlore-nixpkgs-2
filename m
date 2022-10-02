From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate and remove `xlibsWrapper`
Date: Sun, 02 Oct 2022 11:12:20 +0000
Message-ID: <194054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/194044 I noticed unusual behaviour of `xlibsWrapper` when `xorg` is overridden. That PR handles override part.

But I think `xlibsWrapper` should just disappear. Where should be no reason (for example) for `pulseaudio` to depend on `freetype` at build time. `xlibsWrapper` is just the wrapper around a few libraries. Quoting `pkgs/top-level/all-packages.nix`:

```nix
  # Avoid using this. It isn't really a wrapper anymore, but we keep the name.
  xlibsWrapper = callPackage ../development/libraries/xlibs-wrapper {
    packages = [
      freetype fontconfig xorg.xorgproto xorg.libX11 xorg.libXt
      xorg.libXft xorg.libXext xorg.libSM xorg.libICE
    ];
  };
```

Mechanically we can replace `xlibsWrapper` with the list of packages it provides. Even better would be to audit needed libraries for each user and use only a subset of them.

-----------------------------

Example fix:
- [x] perlPackages.X11Protocol: https://github.com/NixOS/nixpkgs/pull/194184
- [x] pulseaudio: https://github.com/NixOS/nixpkgs/pull/194110

More packages to fix:
- [x] Xaw3d: https://github.com/NixOS/nixpkgs/pull/204293
- [x] emacs: https://github.com/NixOS/nixpkgs/pull/204027
- [x] fox_1_6: https://github.com/NixOS/nixpkgs/pull/204344
- [x] geant4: https://github.com/NixOS/nixpkgs/pull/203570
- [x] gnustep.back: https://github.com/NixOS/nixpkgs/pull/204347
- [x] gtk2: https://github.com/NixOS/nixpkgs/pull/207999
- [x] haskellPackages.gi-xlib: https://github.com/NixOS/nixpkgs/pull/204751
- [x] haskellPackages.greenclip:
- [x] haskellPackages.gtk-traymanager:
- [x] lesstif: https://github.com/NixOS/nixpkgs/pull/204011
- [x] monotoneViz: https://github.com/NixOS/nixpkgs/pull/205484
- [x] motif: https://github.com/NixOS/nixpkgs/pull/204013
- [x] mythtv: https://github.com/NixOS/nixpkgs/pull/203727
- [x] ocaml-ng.ocamlPackages_4_00_1.ocaml: https://github.com/NixOS/nixpkgs/pull/205480
- [x] poetry2nix/overrides/default.nix: https://github.com/NixOS/nixpkgs/pull/207729
  - [x]  https://github.com/nix-community/poetry2nix/pull/897
- [x] pypy2, pypy3: https://github.com/NixOS/nixpkgs/pull/204155
- [x] qgis: https://github.com/NixOS/nixpkgs/pull/206154
- [x] qgis-ltr: https://github.com/NixOS/nixpkgs/pull/206155
- [x] qt6Packages.qtbase: https://github.com/NixOS/nixpkgs/pull/204687
- [x] qt6Packages.qtwayland: https://github.com/NixOS/nixpkgs/pull/204689
- [x] rPackages.Cairo: https://github.com/NixOS/nixpkgs/pull/204685
- [x] rPackages.devEMF: https://github.com/NixOS/nixpkgs/pull/204684
- [x] rPackages.imager: https://github.com/NixOS/nixpkgs/pull/204550
- [x] rPackages,rgl: https://github.com/NixOS/nixpkgs/pull/204518
- [x] tightvnc: https://github.com/NixOS/nixpkgs/pull/203573
- [x] weston: https://github.com/NixOS/nixpkgs/pull/203576

Fixed packages:
- [x] astromenace: https://github.com/NixOS/nixpkgs/pull/195043
- [x] catclock: https://github.com/NixOS/nixpkgs/pull/195049
- [x] clanlib: https://github.com/NixOS/nixpkgs/pull/195215
- [x] conky: https://github.com/NixOS/nixpkgs/pull/195200
- [x] elinks: https://github.com/NixOS/nixpkgs/pull/195222
- [x] fox: https://github.com/NixOS/nixpkgs/pull/198538
- [x] freeglut: https://github.com/NixOS/nixpkgs/pull/198661
- [x] ghostscript, ghostscriptX: https://github.com/NixOS/nixpkgs/pull/194462
- [x] gnome2.libgnomeui: https://github.com/NixOS/nixpkgs/pull/194500
- [x] glbinding: https://github.com/NixOS/nixpkgs/pull/201262
- [x] glew, glew-egl: https://github.com/NixOS/nixpkgs/pull/198670
- [x] glew110: https://github.com/NixOS/nixpkgs/pull/198671
- [x] imhex: https://github.com/NixOS/nixpkgs/pull/201606
- [x] imlib2, imlib2Full: https://github.com/NixOS/nixpkgs/pull/194491
- [x] ion3: https://github.com/NixOS/nixpkgs/pull/198221
- [x] libagar: https://github.com/NixOS/nixpkgs/pull/201460
- [x] libstroke: https://github.com/NixOS/nixpkgs/pull/201259
- [x] lirc: https://github.com/NixOS/nixpkgs/pull/201239
- [x] mitschemeX11: https://github.com/NixOS/nixpkgs/pull/202441
- [x] ncview: https://github.com/NixOS/nixpkgs/pull/201223
- [x] nedit: https://github.com/NixOS/nixpkgs/pull/198611
- [x] notion: https://github.com/NixOS/nixpkgs/pull/198610
- [x] oneko: https://github.com/NixOS/nixpkgs/pull/198555
- [x] openrw: https://github.com/NixOS/nixpkgs/pull/198553
- [x] pasystray: https://github.com/NixOS/nixpkgs/pull/198543
- [x] pcb: https://github.com/NixOS/nixpkgs/pull/194691
- [x] povray: https://github.com/NixOS/nixpkgs/pull/198540
- [x] pythonFull: https://github.com/NixOS/nixpkgs/pull/198672
- [x] qemacs: https://github.com/NixOS/nixpkgs/pull/201215
- [x] qmmp: https://github.com/NixOS/nixpkgs/pull/198536
- [x] rss-glx: https://github.com/NixOS/nixpkgs/pull/197797
- [x] scrot: https://github.com/NixOS/nixpkgs/pull/198407
- [x] soxt: https://github.com/NixOS/nixpkgs/pull/198534
- [x] survex: https://github.com/NixOS/nixpkgs/pull/201153
- [x] synergy: https://github.com/NixOS/nixpkgs/pull/201144
- [x] ted: https://github.com/NixOS/nixpkgs/pull/198415
- [x] unclutter: https://github.com/NixOS/nixpkgs/pull/198524
- [x] unclutter-xfixes: https://github.com/NixOS/nixpkgs/pull/198523
- [x] vlc: https://github.com/NixOS/nixpkgs/pull/198496
- [x] voxelands: https://github.com/NixOS/nixpkgs/pull/198506
- [x] wordnet: https://github.com/NixOS/nixpkgs/pull/198497
- [x] xautolock: https://github.com/NixOS/nixpkgs/pull/198485
- [x] xfe: https://github.com/NixOS/nixpkgs/pull/198483
- [x] x11_ssh_askpass: https://github.com/NixOS/nixpkgs/pull/194492
- [x] xfig: https://github.com/NixOS/nixpkgs/pull/198420
- [x] xidlehook: https://github.com/NixOS/nixpkgs/pull/198436
- [x] xine-ui: https://github.com/NixOS/nixpkgs/pull/198438
- [x] xinput_calibrator: https://github.com/NixOS/nixpkgs/pull/198429
- [x] xmountains: https://github.com/NixOS/nixpkgs/pull/198225
- [x] xspim: https://github.com/NixOS/nixpkgs/pull/198426
- [x] xtrlock-pam: https://github.com/NixOS/nixpkgs/pull/198421
- [x] xwinwrap: https://github.com/NixOS/nixpkgs/pull/198228
- [x] xxgdb: https://github.com/NixOS/nixpkgs/pull/198219
- [x] zoom: https://github.com/NixOS/nixpkgs/pull/198418

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194054
