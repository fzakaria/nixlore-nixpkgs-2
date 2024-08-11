From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Sun, 11 Aug 2024 22:36:47 +0000
Message-ID: <214906.c2282911446@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2282911446
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did another pass over this, applying some fixes.

I tested the build of the following packages. They all did build (native,
x86_64-linux).

I also tested cross-compilation for aarch64-linux (from x86_64-linux).

In places where cross compilation did fail, I compared with
cross status before the PR, to ensure it didn't regress due to this PR.

The checkout I compared with was origin/master
(617bfe5fa96cd753f7bfc60be43050daac390425) with
617bfe5fa96cd753f7bfc60be43050daac390425 cherry-picked on top, as I had that
worktree laying around.

 - [x] `cagebreak` ([x] cross)
 - [ ] ~`cardboard` (marked as `meta.broken`)~
 - [x] `clightd` ([x] cross)
 - [x] `deepin.dwayland` (cross already previously broken for unrelated reasons, "Could NOT find ECM (missing: ECM_DIR)")
 - [x] `enlightment.efl` (cross already previously broken on `ibus` dep)
 - [x] `fcitx5` (cross already previously broken on `xcb-imdkit` dep)
 - [x] `gamescope` ([x] cross fixed thanks to this PR, and by fixing patchelf reference)
 - [x] `gnome.mutter` (cross already previously broken on `libgweather` dep)
 - [x] `gnome.mutter43` (cross already previously broken on `libgweather` dep)
 - [x] `gst_all_1.gst-plugins-bad` ([x] cross)
 - [x] `gst_all_1.gst-plugins-base` ([x] cross)
 - [x] `gtk-layer-shell` ([x] cross)
 - [x] `hello-wayland` ([x] cross)
 - [x] `kitty` (cross already previously broken for unrelated reasons, "No package 'harfbuzz' found")
 - [x] `labwc` ([x] cross)
 - [x] `latte-dock` (cross already previously broken on `libgweather` dep)
 - [x] `libwpe-fdo` ([x] cross)
 - [x] `looking-glass-client` (x86 only according to meta)
 - [x] `maliit-framework` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `phoc` (cross already previously broken on `libgweather` dep)
 - [x] `phosh` (cross already previously broken on `libgweather` dep)
 - [x] `phosh-mobile-settings` (cross already previously broken on `libgweather` dep)
 - [x] `plasma5Packages.kguiaddons` (cross already previously broken on "qtsvg detected mismatched Qt dependencies") 
 - [x] `plasma5Packages.kidletime` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.krfb` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.kscreenlocker` (cross already previously broken on "qtsvg detected mismatched Qt dependencies") 
 - [x] `plasma5Packages.kwayland` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.kwin` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.plasma-integration` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.plasma-remotecontrollers` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.plasma-workspace` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `plasma5Packages.xdg-desktop-portal-kde` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `python3.pkgs.pywayland` ([x] cross)
 - [x] `river` (cross broken due to already previously broken zig build)
 - [x] `river-tag-overlay` ([x] cross)
 - [x] `rofi-wayland` ([x] cross)
 - [x] `squeekboard` (cross already fails with "Relocations in generic ELF (EM: 62)" during linking)
 - [x] `tofi` ([x] cross)
 - [x] `vaapiIntel` (x86 only according to meta)
 - [x] `vlc` (cross already previously broken on "qtsvg detected mismatched Qt dependencies")
 - [x] `vulkan-cts` (cross already previously broken with missing "SPIRV-Headers")
 - [x] `vulkan-tools` ([x] cross)
 - [x] `waffle` ([x] cross)
 - [x] `way-displays` ([x] cross)
 - [x] `waylock` (cross broken due to already previously broken zig build)
 - [x] `webkitgtk` ([x] cross, but only `webkitgtk_6_0` tested)
 - [x] `wio` ([x] cross)
 - [x] `wayland-scanner` ([x] cross)
 - [x] `clightd` ([x] cross)
 - [x] `freerdp` ([x] cross)
 - [x] `freerdp3` (cross build fails ("No target "sdl-common-res2bin"), but previously even its deps were broken)

Please take a look. This is ready for review, undrafting.
