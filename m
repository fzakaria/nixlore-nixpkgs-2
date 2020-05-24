From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] requested changes
Date: Sun, 24 May 2020 10:52:02 +0000
Message-ID: <88767.patch.214dec376ef0@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/214dec376ef06d42fc55a4864e7ac559d31bb6af
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/phoc/default.nix             | 4 ++--
 pkgs/applications/misc/squeekboard/default.nix      | 2 --
 pkgs/applications/window-managers/phosh/default.nix | 4 ++--
 3 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index 36e668dd1c0c..99161bb9a8e4 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitLab
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , wrapGAppsHook
 , libinput
 , gnome3
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-    pkgconfig
+    pkg-config
     wrapGAppsHook
   ];
 
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index a99214c30d64..a60d289d20be 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -71,8 +71,6 @@ rustPlatform.buildRustPackage rec {
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
-  mesonFlags = [ "-Ddepdatadir=${placeholder "out"}/usr/share" ];
-
   # Don't use buildRustPackage phases, only use it for rust deps setup
   configurePhase = null;
   buildPhase = null;
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 1e8a70ec68da..810c66a0da6a 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -4,7 +4,7 @@
 , substituteAll
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , wrapGAppsHook
 , libhandy
 , pulseaudio
@@ -59,7 +59,7 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-    pkgconfig
+    pkg-config
     wrapGAppsHook
   ];
 
