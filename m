From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libproxy: use libnm instead of full networkmanager
Date: Wed, 05 Jul 2023 20:34:50 +0000
Message-ID: <241762.patch.9c6eb258dfca@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762/commits/9c6eb258dfcaadaff91d4e3c286999eb187c91d7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to reduce closure size
---
 pkgs/development/libraries/libproxy/default.nix  | 4 ++--
 pkgs/tools/networking/networkmanager/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
index 62ddcd673900..e08364208d46 100644
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -6,7 +6,7 @@
 , cmake
 , zlib
 , dbus
-, networkmanager
+, libnm
 , enableJavaScript ? stdenv.isDarwin || lib.meta.availableOn stdenv.hostPlatform duktape
 , duktape
 , pcre
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   ] else [
     glib
     dbus
-    networkmanager
+    libnm
   ]);
 
   cmakeFlags = [
diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 24640f7ce41f..b360ba75f795 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     curl
     jansson
     dbus # used to get directory paths with pkg-config during configuration
-  ] ++ lib.optionals libnmOnly [
+  ] ++ lib.optionals (!libnmOnly) [
     # for nmtui
     newt
     readline
