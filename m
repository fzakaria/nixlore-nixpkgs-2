From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opera fails to build on master and nixpkgs-unstable
Date: Tue, 27 Apr 2021 14:09:07 +0000
Message-ID: <120873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120873
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Opera fails to build on the `nixpkgs-unstable` and `master` branches of nixpkgs (due to missing dependencies on libdrm and libgbm?).

**To Reproduce**
Steps to reproduce the behavior:
1. Be on master/nixpkgs-unstable brnch
2. `nix-build -A opera`

**Expected behavior**
Opera should build

**Additional context**

 Full build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ggcfbn97k67gng1hjzp2zdh79pfik976-opera-stable_68.0.3618.63_amd64.deb
source root is usr
setting SOURCE_DATE_EPOCH to timestamp 1588107289 of file usr/share/mime/packages/opera-stable.xml
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
glibPreFixupPhase
@nix { "action": "setPhase", "phase": "gappsWrapperArgsHook" }
gappsWrapperArgsHook
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
dropIconThemeCache
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
Wrapping link: '/nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/bin/opera'
shrinking RPATHs of ELF executables and libraries in /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libGLESv2.so
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libEGL.so
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libffmpeg.so
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_autoupdate
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_crashreporter
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_sandbox
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/swiftshader/libGLESv2.so
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/swiftshader/libEGL.so
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/crashpad_handler
shrinking /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libvk_swiftshader.so
strip is /nix/store/5xyjd2qiily84lcv2w2grmwsb8r1hqpr-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib  /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/bin 
patching script interpreter paths in /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63
checking for references to /build/ in /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libGLESv2.so
  libX11.so.6 -> found: /nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib/libX11.so.6
setting RPATH to: /nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libEGL.so
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libffmpeg.so
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_autoupdate
  libcurl.so.4 -> found: /nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib/libcurl.so.4
  libgobject-2.0.so.0 -> found: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libgobject-2.0.so.0
  libglib-2.0.so.0 -> found: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libglib-2.0.so.0
  libdbus-1.so.3 -> found: /nix/store/vxr3xavxcv21i7303cylb3l3fk4w7q5d-dbus-1.12.20-lib/lib/libdbus-1.so.3
setting RPATH to: /nix/store/p5lh3n9s86w0icig8a5sh22yrawf7k56-libpulseaudio-14.2/lib:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/lib:/nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/vxr3xavxcv21i7303cylb3l3fk4w7q5d-dbus-1.12.20-lib/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_crashreporter
  libcurl.so.4 -> found: /nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib/libcurl.so.4
setting RPATH to: /nix/store/p5lh3n9s86w0icig8a5sh22yrawf7k56-libpulseaudio-14.2/lib:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/lib:/nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera_sandbox
setting RPATH to: /nix/store/p5lh3n9s86w0icig8a5sh22yrawf7k56-libpulseaudio-14.2/lib:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/swiftshader/libGLESv2.so
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/swiftshader/libEGL.so
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera
  libffmpeg.so -> found: /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libffmpeg.so
  libcurl.so.4 -> found: /nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib/libcurl.so.4
  libgobject-2.0.so.0 -> found: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libgobject-2.0.so.0
  libglib-2.0.so.0 -> found: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libglib-2.0.so.0
  libnss3.so -> found: /nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib/libnss3.so
  libnssutil3.so -> found: /nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib/libnssutil3.so
  libsmime3.so -> found: /nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib/libsmime3.so
  libnspr4.so -> found: /nix/store/ply71yy19rkmhimpqrx7r5fqclkibcbl-nspr-4.30/lib/libnspr4.so
  libpangocairo-1.0.so.0 -> found: /nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib/libpangocairo-1.0.so.0
  libpango-1.0.so.0 -> found: /nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib/libpango-1.0.so.0
  libcairo.so.2 -> found: /nix/store/gnqpb9my6070234qqkr2yyf2d2m4884b-cairo-1.16.0/lib/libcairo.so.2
  libgio-2.0.so.0 -> found: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib/libgio-2.0.so.0
  libgdk_pixbuf-2.0.so.0 -> found: /nix/store/70rjmwippnbf69mdy6scx5qxcd22p3dw-gdk-pixbuf-2.42.2/lib/libgdk_pixbuf-2.0.so.0
  libdbus-1.so.3 -> found: /nix/store/vxr3xavxcv21i7303cylb3l3fk4w7q5d-dbus-1.12.20-lib/lib/libdbus-1.so.3
  libX11.so.6 -> found: /nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib/libX11.so.6
  libX11-xcb.so.1 -> found: /nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib/libX11-xcb.so.1
  libxcb.so.1 -> found: /nix/store/241qgib6605al7w00kfm1kz82v2icrsa-libxcb-1.14/lib/libxcb.so.1
  libxcb-dri3.so.0 -> found: /nix/store/241qgib6605al7w00kfm1kz82v2icrsa-libxcb-1.14/lib/libxcb-dri3.so.0
  libXcomposite.so.1 -> found: /nix/store/nla79lalny48kjlq25qk103f7iz7c4kn-libXcomposite-0.4.5/lib/libXcomposite.so.1
  libXcursor.so.1 -> found: /nix/store/xjnx0fjhjd6w4mida3283h84l0zsmbrd-libXcursor-1.2.0/lib/libXcursor.so.1
  libXdamage.so.1 -> found: /nix/store/bhasz36wymglf4xpfjidnvdwgj62rn6h-libXdamage-1.1.5/lib/libXdamage.so.1
  libXext.so.6 -> found: /nix/store/sphlk046s2i6zqj9nalifwhnp1ynck6z-libXext-1.3.4/lib/libXext.so.6
  libXfixes.so.3 -> found: /nix/store/q2nfsa9vbj0zy65xh19pwkip7ib1rnb6-libXfixes-5.0.3/lib/libXfixes.so.3
  libXi.so.6 -> found: /nix/store/qxifgd2561ngv9xiizd9clzdfnm6d2m7-libXi-1.7.10/lib/libXi.so.6
  libXrender.so.1 -> found: /nix/store/55jrjpd1jy4p1scpf5h236q8iq2al8wn-libXrender-0.9.10/lib/libXrender.so.1
  libXtst.so.6 -> found: /nix/store/0yd13yqdqnwc92ra8svfpzd81cr4vdy6-libXtst-1.2.3/lib/libXtst.so.6
  libexpat.so.1 -> found: /nix/store/sfzav51kd5gsjnfll2i2br8vg37acyd3-expat-2.2.10/lib/libexpat.so.1
  libXss.so.1 -> found: /nix/store/66fy3q737qiwhaq99fmpn4hd0n1l4dxa-libXScrnSaver-1.2.3/lib/libXss.so.1
  libdrm.so.2 -> not found!
  libXrandr.so.2 -> found: /nix/store/njf49si0qx50ri83nypncynv85k1j117-libXrandr-1.5.2/lib/libXrandr.so.2
  libgbm.so.1 -> not found!
  libasound.so.2 -> found: /nix/store/2cn2jq3lzas1w5c2n4s1pj5xrzgp97dx-alsa-lib-1.2.4/lib/libasound.so.2
  libatk-1.0.so.0 -> found: /nix/store/3i52y1ky0rf8m7bd5727jy9d5rj9klzx-atk-2.36.0/lib/libatk-1.0.so.0
  libatk-bridge-2.0.so.0 -> found: /nix/store/a2pm32mn71kkrczgg3b1mvf03qinkcsy-at-spi2-atk-2.38.0/lib/libatk-bridge-2.0.so.0
  libatspi.so.0 -> found: /nix/store/67m8khxs36m091540bacp455j1363b3n-at-spi2-core-2.38.0/lib/libatspi.so.0
  libcups.so.2 -> found: /nix/store/2sps1317v55n24cizwb93xa931mf96k0-cups-2.3.3-lib/lib/libcups.so.2
  libgtk-3.so.0 -> found: /nix/store/0cq5dbv477zsvvq97km8jz23cwg8b2qy-gtk+3-3.24.27/lib/libgtk-3.so.0
  libgdk-3.so.0 -> found: /nix/store/0cq5dbv477zsvvq97km8jz23cwg8b2qy-gtk+3-3.24.27/lib/libgdk-3.so.0
setting RPATH to: /nix/store/p5lh3n9s86w0icig8a5sh22yrawf7k56-libpulseaudio-14.2/lib:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/lib:/nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib:/nix/store/xibfb1wdyihnq5a552vpxbi0f586yjjh-curl-7.74.0/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib:/nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib:/nix/store/vikdjrf7d7a3bs01xj7i24vbvh35va4j-nss-3.63/lib:/nix/store/ply71yy19rkmhimpqrx7r5fqclkibcbl-nspr-4.30/lib:/nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib:/nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib:/nix/store/gnqpb9my6070234qqkr2yyf2d2m4884b-cairo-1.16.0/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/70rjmwippnbf69mdy6scx5qxcd22p3dw-gdk-pixbuf-2.42.2/lib:/nix/store/vxr3xavxcv21i7303cylb3l3fk4w7q5d-dbus-1.12.20-lib/lib:/nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib:/nix/store/djw8w7b79mlcvdhvqjk8138j8an614kc-libX11-1.7.0/lib:/nix/store/241qgib6605al7w00kfm1kz82v2icrsa-libxcb-1.14/lib:/nix/store/241qgib6605al7w00kfm1kz82v2icrsa-libxcb-1.14/lib:/nix/store/nla79lalny48kjlq25qk103f7iz7c4kn-libXcomposite-0.4.5/lib:/nix/store/xjnx0fjhjd6w4mida3283h84l0zsmbrd-libXcursor-1.2.0/lib:/nix/store/bhasz36wymglf4xpfjidnvdwgj62rn6h-libXdamage-1.1.5/lib:/nix/store/sphlk046s2i6zqj9nalifwhnp1ynck6z-libXext-1.3.4/lib:/nix/store/q2nfsa9vbj0zy65xh19pwkip7ib1rnb6-libXfixes-5.0.3/lib:/nix/store/qxifgd2561ngv9xiizd9clzdfnm6d2m7-libXi-1.7.10/lib:/nix/store/55jrjpd1jy4p1scpf5h236q8iq2al8wn-libXrender-0.9.10/lib:/nix/store/0yd13yqdqnwc92ra8svfpzd81cr4vdy6-libXtst-1.2.3/lib:/nix/store/sfzav51kd5gsjnfll2i2br8vg37acyd3-expat-2.2.10/lib:/nix/store/66fy3q737qiwhaq99fmpn4hd0n1l4dxa-libXScrnSaver-1.2.3/lib:/nix/store/njf49si0qx50ri83nypncynv85k1j117-libXrandr-1.5.2/lib:/nix/store/2cn2jq3lzas1w5c2n4s1pj5xrzgp97dx-alsa-lib-1.2.4/lib:/nix/store/3i52y1ky0rf8m7bd5727jy9d5rj9klzx-atk-2.36.0/lib:/nix/store/a2pm32mn71kkrczgg3b1mvf03qinkcsy-at-spi2-atk-2.38.0/lib:/nix/store/67m8khxs36m091540bacp455j1363b3n-at-spi2-core-2.38.0/lib:/nix/store/2sps1317v55n24cizwb93xa931mf96k0-cups-2.3.3-lib/lib:/nix/store/0cq5dbv477zsvvq97km8jz23cwg8b2qy-gtk+3-3.24.27/lib:/nix/store/0cq5dbv477zsvvq97km8jz23cwg8b2qy-gtk+3-3.24.27/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/crashpad_handler
setting RPATH to: /nix/store/p5lh3n9s86w0icig8a5sh22yrawf7k56-libpulseaudio-14.2/lib:/nix/store/piwibdb9y24dqpn91vyfx06ql9zsk8wn-systemd-247.6/lib
searching for dependencies of /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/libvk_swiftshader.so
autoPatchelfHook could not satisfy dependency libdrm.so.2 wanted by /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera
autoPatchelfHook could not satisfy dependency libgbm.so.1 wanted by /nix/store/1wpkama7ycynqg70cv2fk9rg7blz9cfx-opera-68.0.3618.63/lib/x86_64-linux-gnu/opera/opera
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
```
**Notify maintainers**
Package has no maintainers

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: opera
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120873
