From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vlc: fix graphicalTest
Date: Mon, 24 Jan 2022 21:38:26 +0000
Message-ID: <156613.patch.476bf1aef57d@nixpkgs.nixlore.dev>
In-Reply-To: <156613@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613/commits/476bf1aef57d55834c4a28a164111192d3632dc7
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index e8ca15e32bb4..a5be1815012e 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, testGraphical
+, testers
 , fetchurl
 , fetchpatch
 , SDL
@@ -81,12 +81,12 @@ let
   inherit (lib) optionalString optional optionals;
   hostIsAarch = stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64;
 in
-let self = stdenv.mkDerivation rec {
+stdenv.mkDerivation (final: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
   version = "3.0.17";
 
   src = fetchurl {
-    url = "http://get.videolan.org/vlc/${version}/vlc-${version}.tar.xz";
+    url = "http://get.videolan.org/vlc/${final.version}/vlc-${final.version}.tar.xz";
     sha256 = "sha256-SL2b8zeqEHoVJOulfFLcSpHin1qX+97pL2pNupA4PNA=";
   };
 
@@ -241,9 +241,9 @@ let self = stdenv.mkDerivation rec {
     cp -R share/hrtfs $out/share/vlc
   '';
 
-  passthru.tests = {
+  passthru.tests = with testers; {
     graphical = testGraphical {
-      package = self;
+      package = final.finalPackage;
       expectedText = "Media";
     };
   };
@@ -255,5 +255,4 @@ let self = stdenv.mkDerivation rec {
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.linux;
   };
-};
-in self
+})
