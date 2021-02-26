From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find libffmpeg.so
Date: Fri, 26 Feb 2021 20:32:29 +0000
Message-ID: <104340.c786879000@nixpkgs.nixlore.dev>
In-Reply-To: <104340@nixpkgs.nixlore.dev>
References: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-786879000
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been working OK for me. I just checked on current nixos-unstable and couldn't reproduce either.

Looking at the package, the situation seems a bit bizarre; on my system, all the dependencies appear to be in the executable RUNPATH and _also_ in the LD_LIBRARY_PATH.

The relevant code stems from here: https://github.com/NixOS/nixpkgs/commit/8753b10808338c52d59dc5f2f74fb9c089ab134c; the description indicates there's been an issue before.

https://github.com/NixOS/nixpkgs/blob/98fc56e481bfd1cc535c210e0d229c47d78b7271/pkgs/applications/networking/instant-messengers/discord/base.nix#L46-L52

I'm not sure what, if anything, is achieved by including the `patchelf` line in the `installPhase` since it gets run automatically later during the fixup anyway... In fact, I don't understand how the above commit changed anything - except that it removed `out/opt/discord` from the desired rpath. On my system, this is found later on during the auto-`patchelf` - look for ffmpeg in the build log:

Build log
```
[craig@samwise:~/nixpkgs]
((f6b5bfdb470...) *$%)$ nix-build . -A discord --check
checking outputs of '/nix/store/x4qjpn8bsw6lcqi677rsa89qvsjn3wxb-discord-0.0.13.drv'...
unpacking sources
unpacking source archive /nix/store/flm29sd7qwihn6azglgzw736snfsp0mb-discord-0.0.13.tar.gz
source root is Discord
setting SOURCE_DATE_EPOCH to timestamp 1607063628 of file Discord/swiftshader/libGLESv2.so
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
gappsWrapperArgsHook
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libvk_swiftshader.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libvulkan.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/.Discord-wrapped
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libGLESv2.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/swiftshader/libGLESv2.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/swiftshader/libEGL.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libEGL.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libffmpeg.so
shrinking /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/chrome-sandbox
rewriting symlink /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/bin/Discord to be relative to /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13
rewriting symlink /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/share/pixmaps/discord.png to be relative to /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13
strip is /nix/store/9f8y44vmjnwdjvzlff0gm3f3g6ycyyqy-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/bin
patching script interpreter paths in /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13
/nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/postinst.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/yyy7wr7r9jwjjqkr1yn643g3wzv010zd-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libvk_swiftshader.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libvulkan.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/.Discord-wrapped
  libffmpeg.so -> found: /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libffmpeg.so
  libgobject-2.0.so.0 -> found: /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libgobject-2.0.so.0
  libglib-2.0.so.0 -> found: /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libglib-2.0.so.0
  libgio-2.0.so.0 -> found: /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libgio-2.0.so.0
  libX11.so.6 -> found: /nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib/libX11.so.6
  libX11-xcb.so.1 -> found: /nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib/libX11-xcb.so.1
  libxcb.so.1 -> found: /nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib/libxcb.so.1
  libxcb-dri3.so.0 -> found: /nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib/libxcb-dri3.so.0
  libXcomposite.so.1 -> found: /nix/store/hc39jdjdyrxyhlf2gcs7d9pvfqgppvv8-libXcomposite-0.4.5/lib/libXcomposite.so.1
  libXcursor.so.1 -> found: /nix/store/giiqqhqk1zyynflm6h38kpqhq42vmqrh-libXcursor-1.2.0/lib/libXcursor.so.1
  libXdamage.so.1 -> found: /nix/store/261hxvhxklrqhiag25l6wq753vgcn4xy-libXdamage-1.1.5/lib/libXdamage.so.1
  libXext.so.6 -> found: /nix/store/cw7ffh2px1sarw3b9w9h6ykjkaq4rz8a-libXext-1.3.4/lib/libXext.so.6
  libXfixes.so.3 -> found: /nix/store/1lrx5wimpqikfwx4wiam0kkdh5kfsahm-libXfixes-5.0.3/lib/libXfixes.so.3
  libXi.so.6 -> found: /nix/store/wnk2fsq8clj4g637wybpx7ic0nbnksb5-libXi-1.7.10/lib/libXi.so.6
  libXrender.so.1 -> found: /nix/store/gra7av8n5gwrxfk8r3niw6rcwk10sa3q-libXrender-0.9.10/lib/libXrender.so.1
  libXtst.so.6 -> found: /nix/store/kbmx94jgcbhcz9l8h59hsxlcqrmqzv41-libXtst-1.2.3/lib/libXtst.so.6
  libnss3.so -> found: /nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib/libnss3.so
  libnssutil3.so -> found: /nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib/libnssutil3.so
  libsmime3.so -> found: /nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib/libsmime3.so
  libnspr4.so -> found: /nix/store/fpbip6kbkykirpln4amhs30lnn8cfx5c-nspr-4.29/lib/libnspr4.so
  libatk-1.0.so.0 -> found: /nix/store/x4ad37j6q7x31s6x9lbacq06qslq6rvc-atk-2.36.0/lib/libatk-1.0.so.0
  libatk-bridge-2.0.so.0 -> found: /nix/store/zfw5fadlj0604bg31jf9by0nbg41lbyg-at-spi2-atk-2.38.0/lib/libatk-bridge-2.0.so.0
  libdbus-1.so.3 -> found: /nix/store/ha3r52724cqfyqv99mlgiy0kh5qrl2x0-dbus-1.12.20-lib/lib/libdbus-1.so.3
  libgdk_pixbuf-2.0.so.0 -> found: /nix/store/0h2yrxxs74gwbd4gcgb7gpbaxyy9mw5b-gdk-pixbuf-2.42.2/lib/libgdk_pixbuf-2.0.so.0
  libgtk-3.so.0 -> found: /nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib/libgtk-3.so.0
  libgdk-3.so.0 -> found: /nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib/libgdk-3.so.0
  libpangocairo-1.0.so.0 -> found: /nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib/libpangocairo-1.0.so.0
  libpango-1.0.so.0 -> found: /nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib/libpango-1.0.so.0
  libcairo.so.2 -> found: /nix/store/ajis1g3fsmlfhq8hs7vr3m734xz09d2c-cairo-1.16.0/lib/libcairo.so.2
  libXrandr.so.2 -> found: /nix/store/h92361l0na9q61lb11j1swhp1gf80kfl-libXrandr-1.5.2/lib/libXrandr.so.2
  libexpat.so.1 -> found: /nix/store/7jxw8jwb7qs8gki67r91d5wxq99z2k23-expat-2.2.10/lib/libexpat.so.1
  libdrm.so.2 -> found: /nix/store/m5xv2wdfnx7qjw9gd6wk3pm7h7ry3if8-libdrm-2.4.104/lib/libdrm.so.2
  libgbm.so.1 -> found: /nix/store/rfrh53sl94l663cpmm333n9ci8ypfzpk-mesa-20.3.4/lib/libgbm.so.1
  libXss.so.1 -> found: /nix/store/4i9y386mgyz1qmpvvkcqznva9j8vq8j3-libXScrnSaver-1.2.3/lib/libXss.so.1
  libasound.so.2 -> found: /nix/store/v8l1i15nc924d39pj7x1crj7527nh57z-alsa-lib-1.2.4/lib/libasound.so.2
  libatspi.so.0 -> found: /nix/store/bzlydmzc47dim3xrx3n7qkpjbrwdl74z-at-spi2-core-2.38.0/lib/libatspi.so.0
  libcups.so.2 -> found: /nix/store/7z0r6bwm32gxqcaipyc21pnwcni751c1-cups-2.3.3-lib/lib/libcups.so.2
setting RPATH to: /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib:/nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib:/nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib:/nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib:/nix/store/hc39jdjdyrxyhlf2gcs7d9pvfqgppvv8-libXcomposite-0.4.5/lib:/nix/store/giiqqhqk1zyynflm6h38kpqhq42vmqrh-libXcursor-1.2.0/lib:/nix/store/261hxvhxklrqhiag25l6wq753vgcn4xy-libXdamage-1.1.5/lib:/nix/store/cw7ffh2px1sarw3b9w9h6ykjkaq4rz8a-libXext-1.3.4/lib:/nix/store/1lrx5wimpqikfwx4wiam0kkdh5kfsahm-libXfixes-5.0.3/lib:/nix/store/wnk2fsq8clj4g637wybpx7ic0nbnksb5-libXi-1.7.10/lib:/nix/store/gra7av8n5gwrxfk8r3niw6rcwk10sa3q-libXrender-0.9.10/lib:/nix/store/kbmx94jgcbhcz9l8h59hsxlcqrmqzv41-libXtst-1.2.3/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/fpbip6kbkykirpln4amhs30lnn8cfx5c-nspr-4.29/lib:/nix/store/x4ad37j6q7x31s6x9lbacq06qslq6rvc-atk-2.36.0/lib:/nix/store/zfw5fadlj0604bg31jf9by0nbg41lbyg-at-spi2-atk-2.38.0/lib:/nix/store/ha3r52724cqfyqv99mlgiy0kh5qrl2x0-dbus-1.12.20-lib/lib:/nix/store/0h2yrxxs74gwbd4gcgb7gpbaxyy9mw5b-gdk-pixbuf-2.42.2/lib:/nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib:/nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib:/nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib:/nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib:/nix/store/ajis1g3fsmlfhq8hs7vr3m734xz09d2c-cairo-1.16.0/lib:/nix/store/h92361l0na9q61lb11j1swhp1gf80kfl-libXrandr-1.5.2/lib:/nix/store/7jxw8jwb7qs8gki67r91d5wxq99z2k23-expat-2.2.10/lib:/nix/store/m5xv2wdfnx7qjw9gd6wk3pm7h7ry3if8-libdrm-2.4.104/lib:/nix/store/rfrh53sl94l663cpmm333n9ci8ypfzpk-mesa-20.3.4/lib:/nix/store/4i9y386mgyz1qmpvvkcqznva9j8vq8j3-libXScrnSaver-1.2.3/lib:/nix/store/v8l1i15nc924d39pj7x1crj7527nh57z-alsa-lib-1.2.4/lib:/nix/store/bzlydmzc47dim3xrx3n7qkpjbrwdl74z-at-spi2-core-2.38.0/lib:/nix/store/7z0r6bwm32gxqcaipyc21pnwcni751c1-cups-2.3.3-lib/lib
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libGLESv2.so
  libX11.so.6 -> found: /nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib/libX11.so.6
  libxcb.so.1 -> found: /nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib/libxcb.so.1
setting RPATH to: /nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib:/nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/swiftshader/libGLESv2.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/swiftshader/libEGL.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libEGL.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/libffmpeg.so
searching for dependencies of /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/chrome-sandbox
/nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13

```
@leo60228 I guess that on your system this isn't happening. Do you have some kind of hardening enabled? If you post your build log we can compare.

readelf -d output from the wrapped executable
```
$ readelf -d /nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord/.Discord-wrapped

Dynamic section at offset 0x79f6000 contains 71 entries:
  Tag        Type                         Name/Value
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/c33n4pky14khh3czhd6gy05xbvvvk30n-discord-0.0.13/opt/Discord:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib:/nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib:/nix/store/yq0m2kngxbjkh8y1kizshl4ym4ydnw7m-libX11-1.7.0/lib:/nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib:/nix/store/cgjnqiby59x6kz9c33g73007ry8bs8qa-libxcb-1.14/lib:/nix/store/hc39jdjdyrxyhlf2gcs7d9pvfqgppvv8-libXcomposite-0.4.5/lib:/nix/store/giiqqhqk1zyynflm6h38kpqhq42vmqrh-libXcursor-1.2.0/lib:/nix/store/261hxvhxklrqhiag25l6wq753vgcn4xy-libXdamage-1.1.5/lib:/nix/store/cw7ffh2px1sarw3b9w9h6ykjkaq4rz8a-libXext-1.3.4/lib:/nix/store/1lrx5wimpqikfwx4wiam0kkdh5kfsahm-libXfixes-5.0.3/lib:/nix/store/wnk2fsq8clj4g637wybpx7ic0nbnksb5-libXi-1.7.10/lib:/nix/store/gra7av8n5gwrxfk8r3niw6rcwk10sa3q-libXrender-0.9.10/lib:/nix/store/kbmx94jgcbhcz9l8h59hsxlcqrmqzv41-libXtst-1.2.3/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/xlbljc9a23cwbnkmxmxzr4hbbhc83pg9-nss-3.60/lib:/nix/store/fpbip6kbkykirpln4amhs30lnn8cfx5c-nspr-4.29/lib:/nix/store/x4ad37j6q7x31s6x9lbacq06qslq6rvc-atk-2.36.0/lib:/nix/store/zfw5fadlj0604bg31jf9by0nbg41lbyg-at-spi2-atk-2.38.0/lib:/nix/store/ha3r52724cqfyqv99mlgiy0kh5qrl2x0-dbus-1.12.20-lib/lib:/nix/store/0h2yrxxs74gwbd4gcgb7gpbaxyy9mw5b-gdk-pixbuf-2.42.2/lib:/nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib:/nix/store/h63xqnjsbgb968fd7i1k5wmfp9pjj3l9-gtk+3-3.24.24/lib:/nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib:/nix/store/q7j3dhx8x0dyyk8dj0736ij02vimh0ic-pango-1.47.0/lib:/nix/store/ajis1g3fsmlfhq8hs7vr3m734xz09d2c-cairo-1.16.0/lib:/nix/store/h92361l0na9q61lb11j1swhp1gf80kfl-libXrandr-1.5.2/lib:/nix/store/7jxw8jwb7qs8gki67r91d5wxq99z2k23-expat-2.2.10/lib:/nix/store/m5xv2wdfnx7qjw9gd6wk3pm7h7ry3if8-libdrm-2.4.104/lib:/nix/store/rfrh53sl94l663cpmm333n9ci8ypfzpk-mesa-20.3.4/lib:/nix/store/4i9y386mgyz1qmpvvkcqznva9j8vq8j3-libXScrnSaver-1.2.3/lib:/nix/store/v8l1i15nc924d39pj7x1crj7527nh57z-alsa-lib-1.2.4/lib:/nix/store/bzlydmzc47dim3xrx3n7qkpjbrwdl74z-at-spi2-core-2.38.0/lib:/nix/store/7z0r6bwm32gxqcaipyc21pnwcni751c1-cups-2.3.3-lib/lib]
 0x0000000000000001 (NEEDED)             Shared library: [libffmpeg.so]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libgobject-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libglib-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libgio-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libX11.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libX11-xcb.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libxcb.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libxcb-dri3.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libXcomposite.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXcursor.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXdamage.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXext.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libXfixes.so.3]
 0x0000000000000001 (NEEDED)             Shared library: [libXi.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libXrender.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXtst.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libnss3.so]
 0x0000000000000001 (NEEDED)             Shared library: [libnssutil3.so]
 0x0000000000000001 (NEEDED)             Shared library: [libsmime3.so]
 0x0000000000000001 (NEEDED)             Shared library: [libnspr4.so]
 0x0000000000000001 (NEEDED)             Shared library: [libatk-1.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libatk-bridge-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libdbus-1.so.3]
 0x0000000000000001 (NEEDED)             Shared library: [libgdk_pixbuf-2.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libgtk-3.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libgdk-3.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libpangocairo-1.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libpango-1.0.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libcairo.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libXrandr.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libexpat.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libdrm.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgbm.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXss.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libasound.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libatspi.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libcups.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000001e (FLAGS)              BIND_NOW STATIC_TLS
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000007 (RELA)               0x1412b8
 0x0000000000000008 (RELASZ)             10821024 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000006ffffff9 (RELACOUNT)          450809
 0x0000000000000017 (JMPREL)             0xb93058
 0x0000000000000002 (PLTRELSZ)           38808 (bytes)
 0x0000000000000003 (PLTGOT)             0x794dff8
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000006 (SYMTAB)             0x7aa2000
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000005 (STRTAB)             0x7af3480
 0x000000000000000a (STRSZ)              870893 (bytes)
 0x000000006ffffef5 (GNU_HASH)           0x568d0
 0x0000000000000019 (INIT_ARRAY)         0x74ea278
 0x000000000000001b (INIT_ARRAYSZ)       272 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x74ea258
 0x000000000000001c (FINI_ARRAYSZ)       32 (bytes)
 0x000000000000000c (INIT)               0x74deebc
 0x000000000000000d (FINI)               0x74deed4
 0x000000006ffffff0 (VERSYM)             0x4fb78
 0x000000006ffffffe (VERNEED)            0x5657c
 0x000000006fffffff (VERNEEDNUM)         11
 0x0000000000000000 (NULL)               0x0
```
