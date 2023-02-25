From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa has a huge amount of dependants
Date: Sat, 25 Feb 2023 12:12:26 +0000
Message-ID: <218232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218232
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Mesa is depended upon by thousands of packages necessitating staging for every bump. Mesa is a package that gets upstream releases pretty much every staging-next cycle and many users depend on fixes they bring.

From what I can tell, packages usually depend on mesa for:

* libgbm
* libdrm (propagated through mesa)
* dri
* gles (headers?)
* other gl stuff

Sample of packages from my closure that depend on it:

* wine
* lutris (via libretro)
* mpv (gbm)
* appimage
* libva
* libvdpau
* qemu
* virglrenderer
* SDL2
* firefox
* egl-wayland
* webkitgtk
* wlroots (libdrm and libgbm)
* xdg-desktop-portal-wlr
* steam FHSenv
* xorgserver/xwayland
* mesa-demos

All chromiums require gbm apparently:

* spotify
* atom
* chromium
* discord
* signal
* libcef
* electron

The first simple step to fixing this is to figure out which packages actually only need libdrm which gets propagated but not actually provided by mesa. These can simply switch to using libdrm directly.

I believe we can replace many if not all instances of gl/gles stuff dependence with libglvnd.

dri is pretty much only depended on by xorgservers which I guess is fine. It's really just those two packages I believe and they're rather small leaf packages.

The big one is libgbm. As long as chromium needs it, tonnes of packages (that have rather lengthy build times I might add) will depend on it.  
Is it possible to decouple libgbm from mesa somehow?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218232
