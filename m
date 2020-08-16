From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vr-video-player: 2020.07.28 -> 2022.03.23
Date: Sun, 16 Aug 2020 22:54:59 +0000
Message-ID: <95627.patch.5e936178ec23@nixpkgs.nixlore.dev>
In-Reply-To: <95627@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627/commits/5e936178ec23179377b21939853a769f4ec3ed6d
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/vr-video-player/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
index 64df195301e5..079334f94204 100644
--- a/pkgs/applications/video/vr-video-player/default.nix
+++ b/pkgs/applications/video/vr-video-player/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchgit, pkg-config, gcc, glm, glew, SDL2, x11, xorg, openvr
+{ stdenv, lib, fetchgit, pkg-config, gcc, glm, glew, SDL2, xlibsWrapper, xorg, openvr
 , makeWrapper, steam-run }:
 
 stdenv.mkDerivation rec {
   pname = "vr-video-player";
-  version = "2020.07.28";
+  version = "2022.03.23";
 
   src = fetchgit {
-    url = "https://git.dec05eba.com/vr-video-player";
-    rev = "9f104ba2f9ab2f05cc2d296cb1abbfd1011c6b25";
-    sha256 = "0ayhp1sxpjd94xzzl1m1nz410al5j3hxkyzz4zcgccqnfwjbdqy0";
+    url = "https://repo.dec05eba.com/vr-video-player";
+    rev = "e6e1d14c01150872fea9198328d862127b4896b6";
+    sha256 = "sha256-gkpncA/r/Vw/OZrqBWxyJw1y96OhTGVgtcj0+g0dTCc=";
   };
 
   buildInputs = [
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     glm
     glew
     SDL2
-    x11
+    xlibsWrapper
     xorg.libXcomposite
     xorg.libXfixes
     openvr
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "A virtual reality video player for Linux running X11";
     license = licenses.bsd3;
     homepage = "https://git.dec05eba.com/vr-video-player";
