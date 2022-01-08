From: "jmc-figueira" <jmc.figueira@campus.fct.unl.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] wine-wayland: fixed wineWow builds with wayland support
Date: Sat, 08 Jan 2022 01:09:35 +0000
Message-ID: <153932.patch.c4367451b3d6@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932/commits/c4367451b3d62b6abd78cdfc676df7bf5111b0da
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/builder-wow.sh |  5 ++--
 pkgs/misc/emulators/wine/default.nix    |  6 ++++-
 pkgs/misc/emulators/wine/wayland.nix    | 33 ++++++++++++++++---------
 3 files changed, 29 insertions(+), 15 deletions(-)

diff --git a/pkgs/misc/emulators/wine/builder-wow.sh b/pkgs/misc/emulators/wine/builder-wow.sh
index c006db3116b5..0dd3194dc536 100644
--- a/pkgs/misc/emulators/wine/builder-wow.sh
+++ b/pkgs/misc/emulators/wine/builder-wow.sh
@@ -1,6 +1,7 @@
 ## build described at http://wiki.winehq.org/Wine64
 
 source $stdenv/setup
+preFlags="${configureFlags}"
 
 unpackPhase
 cd $TMP/$sourceRoot
@@ -11,14 +12,14 @@ mkdir -p $TMP/wine-wow $TMP/wine64
 
 cd $TMP/wine64
 sourceRoot=`pwd`
-configureFlags="--enable-win64"
+configureFlags="${preFlags} --enable-win64"
 configurePhase
 buildPhase
 # checkPhase
 
 cd $TMP/wine-wow
 sourceRoot=`pwd`
-configureFlags="--with-wine64=../wine64"
+configureFlags="${preFlags} --with-wine64=../wine64"
 configurePhase
 buildPhase
 # checkPhase
diff --git a/pkgs/misc/emulators/wine/default.nix b/pkgs/misc/emulators/wine/default.nix
index 5884d36dc8c4..32e860d4d080 100644
--- a/pkgs/misc/emulators/wine/default.nix
+++ b/pkgs/misc/emulators/wine/default.nix
@@ -7,6 +7,8 @@
 # Make additional configurations on demand:
 # wine.override { wineBuild = "wine32"; wineRelease = "staging"; };
 { lib, stdenv, callPackage,
+  pkgs,
+  pkgsi686Linux,
   wineRelease ? "stable",
   wineBuild ? if stdenv.hostPlatform.system == "x86_64-linux" then "wineWow" else "wine32",
   pngSupport ? false,
@@ -70,7 +72,9 @@ else
   (if wineRelease == "wayland" then
     callPackage ./wayland.nix {
       wineWayland = wine-build wineBuild "wayland";
-      inherit vulkanSupport vkd3dSupport;
+      inherit pulseaudioSupport vulkanSupport vkd3dSupport;
+
+      pkgArches = lib.optionals (wineBuild == "wine32" || wineBuild == "wineWow") [ pkgsi686Linux ] ++ lib.optionals (wineBuild == "wine64" || wineBuild == "wineWow") [ pkgs ];
     }
     else
       wine-build wineBuild wineRelease
diff --git a/pkgs/misc/emulators/wine/wayland.nix b/pkgs/misc/emulators/wine/wayland.nix
index 4dd4c9bd3b18..cf8ed2758d06 100644
--- a/pkgs/misc/emulators/wine/wayland.nix
+++ b/pkgs/misc/emulators/wine/wayland.nix
@@ -1,21 +1,30 @@
-{ lib, callPackage, wineWayland, vulkanSupport, vkd3dSupport }:
+{ stdenv, lib, callPackage, wineWayland, pkgArches, pulseaudioSupport, vulkanSupport, vkd3dSupport }:
 
 with callPackage ./util.nix {};
 
-(lib.overrideDerivation wineWayland (self: {
-  buildInputs = (toBuildInputs wineWayland.pkgArches (pkgs: [ pkgs.wayland pkgs.libxkbcommon pkgs.wayland-protocols pkgs.wayland.dev pkgs.libxkbcommon.dev ])) ++ (lib.subtractLists (toBuildInputs wineWayland.pkgArches (pkgs: [ pkgs.xorg.libX11 pkgs.xorg.libXi pkgs.xorg.libXcursor pkgs.xorg.libXrandr pkgs.xorg.libXrender pkgs.xorg.libXxf86vm pkgs.xorg.libXcomposite pkgs.xorg.libXext ])) self.buildInputs);
+(wineWayland.overrideAttrs (old: rec {
+  name = "${old.name}-wayland";
 
-  name = "${self.name}-wayland";
+  buildInputs = (toBuildInputs pkgArches (pkgs: [ pkgs.wayland pkgs.libxkbcommon pkgs.wayland-protocols pkgs.wayland.dev pkgs.libxkbcommon.dev ])) ++ (lib.subtractLists (toBuildInputs pkgArches (pkgs: [ pkgs.xorg.libX11 pkgs.xorg.libXi pkgs.xorg.libXcursor pkgs.xorg.libXrandr pkgs.xorg.libXrender pkgs.xorg.libXxf86vm pkgs.xorg.libXcomposite pkgs.xorg.libXext ])) old.buildInputs);
 
-  configureFlags = self.configureFlags
+  NIX_LDFLAGS = toString (map (path: "-rpath " + path) (
+    map (x: "${lib.getLib x}/lib") ([ stdenv.cc.cc ] ++ buildInputs)
+    # libpulsecommon.so is linked but not found otherwise
+    ++ lib.optionals pulseaudioSupport (map (x: "${lib.getLib x}/lib/pulseaudio")
+        (toBuildInputs pkgArches (pkgs: [ pkgs.libpulseaudio ])))
+    ++ (map (x: "${lib.getLib x}/share/wayland-protocols")
+        (toBuildInputs pkgArches (pkgs: [ pkgs.wayland-protocols ])))
+  ));
+
+  configureFlags = old.configureFlags
     ++ [ "--with-wayland" ]
     ++ lib.optionals vulkanSupport [ "--with-vulkan" ]
     ++ lib.optionals vkd3dSupport [ "--with-vkd3d" ];
 
-})) // {
-  meta = wineWayland.meta // {
-    description = "An Open Source implementation of the Windows API on top of OpenGL and Unix (with experimental Wayland support)";
-    platforms = (lib.remove "x86_64-darwin" wineWayland.meta.platforms);
-    maintainers = wineWayland.meta.maintainers ++ [ lib.maintainers.jmc-figueira ];
-  };
-}
+
+    meta = old.meta // {
+      description = "An Open Source implementation of the Windows API on top of OpenGL and Unix (with experimental Wayland support)";
+      platforms = (lib.remove "x86_64-darwin" old.meta.platforms);
+      maintainers = old.meta.maintainers ++ [ lib.maintainers.jmc-figueira ];
+    };
+}))
