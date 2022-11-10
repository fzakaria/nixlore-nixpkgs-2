From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uxplay: fix build on darwin
Date: Thu, 10 Nov 2022 10:48:13 +0000
Message-ID: <200514.patch.20cf3ae2d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <200514@nixpkgs.nixlore.dev>
References: <200514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200514/commits/20cf3ae2d9a62495d98a0102eb8fe73f3015b142
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uxplay/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
index 15556ace978e..5b91d7c0df5d 100644
--- a/pkgs/servers/uxplay/default.nix
+++ b/pkgs/servers/uxplay/default.nix
@@ -1,14 +1,14 @@
 { lib
 , stdenv
-, pkg-config
 , fetchFromGitHub
 , cmake
+, openssl
+, libplist
+, pkg-config
 , wrapGAppsHook
 , avahi
 , avahi-compat
-, openssl
 , gst_all_1
-, libplist
 }:
 
 stdenv.mkDerivation rec {
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KkYIj5W6yMQi8En24Bo77GMK/AOS2qJhadQJYSd7gXs=";
   };
 
+  postPatch = ''
+    substituteInPlace lib/CMakeLists.txt \
+      --replace ".a" "${stdenv.hostPlatform.extensions.sharedLibrary}"
+    sed -i '/PKG_CONFIG_EXECUTABLE/d' renderers/CMakeLists.txt
+  '';
+
   nativeBuildInputs = [
     cmake
     openssl
@@ -42,7 +48,6 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     homepage = "https://github.com/FDH2/UxPlay";
     description = "AirPlay Unix mirroring server";
     license = licenses.gpl3Plus;
