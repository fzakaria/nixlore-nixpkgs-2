From: "branwright1" <ignacy423@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: refactor
Date: Sat, 01 May 2021 10:36:11 +0000
Message-ID: <121383.patch.59345a38b7d7@nixpkgs.nixlore.dev>
In-Reply-To: <121383@nixpkgs.nixlore.dev>
References: <121383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121383/commits/59345a38b7d71d0b5d2e65b2b0bcf727a9020cda
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/river/default.nix         | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 9b40d34b6f24..e2e0d574dd96 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv ,fetchFromGitHub
-, zig, wayland, pkg-config, scdoc
-, xwayland, wayland-protocols, wlroots
-, libxkbcommon, pixman, udev, libevdev, libX11, libGL
+, wayland-protocols, wlroots, pixman, libxkbcommon, udev, libevdev, libX11, libGL
+, zig, wayland, xwayland, pkg-config, scdoc
 }:
 
 stdenv.mkDerivation rec {
@@ -16,27 +15,36 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  buildInputs = [ xwayland wayland-protocols wlroots pixman
-    libxkbcommon pixman udev libevdev libX11 libGL
+  buildInputs = [
+    wayland-protocols
+    wlroots
+    pixman
+    libxkbcommon
+    udev
+    libevdev
+    libX11
+    libGL
   ];
 
   preBuild = ''
     export HOME=$TMPDIR
   '';
   installPhase = ''
+    runHook preInstall
     zig build -Drelease-safe -Dxwayland -Dman-pages --prefix $out install
+    runHook postInstall
   '';
 
-  nativeBuildInputs = [ zig wayland scdoc pkg-config ];
+  nativeBuildInputs = [ zig wayland xwayland scdoc pkg-config ];
 
   installFlags = [ "DESTDIR=$(out)" ];
 
   meta = with lib; {
+    homepage = "https://github.com/ifreund/river";
     description = "A dynamic tiling wayland compositor";
     longDescription = ''
       river is a dynamic tiling wayland compositor that takes inspiration from dwm and bspwm.
     '';
-    homepage = "https://github.com/ifreund/river";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ branwright1 ];
