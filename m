From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud-client: build dolphin plugin
Date: Sat, 16 Apr 2022 03:14:47 +0000
Message-ID: <168866.patch.60714e2cd319@nixpkgs.nixlore.dev>
In-Reply-To: <168866@nixpkgs.nixlore.dev>
References: <168866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168866/commits/60714e2cd319d3217e33397e65a63ad8beb4a8e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/nextcloud-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
index deac64c903e1..4b3a68352416 100644
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ b/pkgs/applications/networking/nextcloud-client/default.nix
@@ -2,6 +2,7 @@
 , mkDerivation
 , fetchFromGitHub
 , cmake
+, extra-cmake-modules
 , inotify-tools
 , libcloudproviders
 , libsecret
@@ -15,6 +16,7 @@
 , qtwebsockets
 , qtquickcontrols2
 , qtgraphicaleffects
+, plasma5Packages
 , sqlite
 , inkscape
 , xdg-utils
@@ -40,6 +42,7 @@ mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     cmake
+    extra-cmake-modules
     inkscape
   ];
 
@@ -49,6 +52,7 @@ mkDerivation rec {
     libsecret
     openssl
     pcre
+    plasma5Packages.kio
     qtbase
     qtkeychain
     qttools
