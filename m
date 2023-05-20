From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtwebengine: add kerberos support
Date: Sat, 20 May 2023 14:01:22 +0000
Message-ID: <233026.patch.cfca86712cc5@nixpkgs.nixlore.dev>
In-Reply-To: <233026@nixpkgs.nixlore.dev>
References: <233026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233026/commits/cfca86712cc5786d0ccb17b7f16aafdeaebc0fb9
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index d8d394444028..49d70197ad3b 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -26,6 +26,8 @@
 , pipewireSupport ? stdenv.isLinux
 , pipewire_0_2
 , postPatch ? ""
+, kerberosSupport ? true
+, libkrb5
 }:
 
 qtModule {
@@ -123,7 +125,8 @@ qtModule {
 
   qmakeFlags = [ "--" "-system-ffmpeg" ]
     ++ lib.optional pipewireSupport "-webengine-webrtc-pipewire"
-    ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
+    ++ lib.optional enableProprietaryCodecs "-proprietary-codecs"
+    ++ lib.optional kerberosSupport "-webengine-kerberos";
 
   propagatedBuildInputs = [
     # Image formats
@@ -159,6 +162,8 @@ qtModule {
   ] ++ lib.optionals pipewireSupport [
     # Pipewire
     pipewire_0_2
+  ] ++ lib.optionals kerberosSupport [
+    libkrb5
   ]
 
   # FIXME These dependencies shouldn't be needed but can't find a way
