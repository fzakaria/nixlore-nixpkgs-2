From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Wed, 15 Sep 2021 17:54:47 +0000
Message-ID: <137899.rc709432885@nixpkgs.nixlore.dev>
In-Reply-To: <137899.rc709344725@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev> <137899.rc709344725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#discussion_r709432885
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -42,12 +43,10 @@ mkDerivation {
>    CXXFLAGS = [
>      "-I${lib.getDev xorgserver}/include/xorg"
>      "-I${lib.getDev xf86inputsynaptics}/include/xorg"
> +    "-I${lib.getDev xf86inputevdev}/include/xorg"
> +    "-I${lib.getDev xf86inputlibinput}/include/xorg"

i checked out your pr and applied this patch
```diff
diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
index 37134f240dc..60dfa987a46 100644
--- a/pkgs/desktops/plasma-5/plasma-desktop/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
@@ -21,7 +21,8 @@ mkDerivation {
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
     boost fontconfig ibus libcanberra_kde libpulseaudio libXcursor libXft xorgserver
-    libxkbfile phonon xf86inputevdev xf86inputsynaptics xinput xkeyboard_config
+    libxkbfile phonon xinput xkeyboard_config
+    xf86inputlibinput xf86inputevdev xf86inputsynaptics
 
     accounts-qt qtdeclarative qtquickcontrols qtquickcontrols2 qtsvg qtx11extras
 
```
but during build i get
```
plasma-desktop> /build/plasma-desktop-5.22.4/kcms/mouse/backends/x11/x11_evdev_backend.cpp:26:10: fatal error: evdev-properties.h: No such file or directory
plasma-desktop>    26 | #include <evdev-properties.h>
plasma-desktop>       |          ^~~~~~~~~~~~~~~~~~~~
```
also tried `xf86inputevdev.dev` but same error
