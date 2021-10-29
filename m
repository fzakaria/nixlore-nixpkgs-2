From: "5A4B48" <hunsaker@ucar.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] synergy: 1.13.1.41 -> 1.14.1.32
Date: Fri, 29 Oct 2021 15:32:43 +0000
Message-ID: <143683.patch.a14c8461d6f8@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683/commits/a14c8461d6f8df5dfb97de72402bbda88beb36f2
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added packages  suggested by flexagoon, reaching out to see how they got the sha256 hash before updating that.
---
 pkgs/applications/misc/synergy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index 890383449247..c8223a7a16ef 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchpatch, fetchFromGitHub, cmake, openssl, qttools
+{ stdenv, lib, fetchpatch, fetchFromGitHub, cmake, openssl, pkg-config, gdk-pixbuf, libnotify, qttools
 , ApplicationServices, Carbon, Cocoa, CoreServices, ScreenSaver
 , xlibsWrapper, libX11, libXi, libXtst, libXrandr, xinput, avahi-compat
 , withGUI ? true, wrapQtAppsHook }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";
 
-  nativeBuildInputs = [ cmake ] ++ lib.optional withGUI wrapQtAppsHook;
+  nativeBuildInputs = [ cmake pkg-config ] ++ lib.optional withGUI wrapQtAppsHook;
 
   dontWrapQtApps = true;
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     ApplicationServices Carbon Cocoa CoreServices ScreenSaver
   ] ++ lib.optionals stdenv.isLinux [
-    xlibsWrapper libX11 libXi libXtst libXrandr xinput avahi-compat
+    xlibsWrapper libX11 libXi libXtst libXrandr xinput avahi-compat gdk-pixbuf libnotify
   ];
 
   installPhase = ''
