From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/7]_psi-plus:_Add_=E2=80=9CenablePlugins=E2=80=9D_build?= =?utf-8?q?_option?=
Date: Fri, 09 Jul 2021 02:06:51 +0000
Message-ID: <129710.patch.cfb888e5258b@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/cfb888e5258b11a24906943112e733e2e21cb4b2
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/psi-plus/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index bead907f0207..8f1dfdba63ef 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -4,25 +4,28 @@
 , libsecret, libgcrypt, libotr, html-tidy, libgpgerror, libsignal-protocol-c
 , usrsctp
 
-# Voice messages
-, voiceMessagesSupport ? true
-, gst_all_1
-
 , chatType ? "basic" # See the assertion below for available options
 , qtwebkit
 , qtwebengine
 
+, enablePlugins ? true
+
+# Voice messages
+, voiceMessagesSupport ? true
+, gst_all_1
+
 , extraCmakeFlags ? [] # In addition to existing ones
 }:
 
-assert builtins.isBool voiceMessagesSupport;
-
 assert builtins.elem (lib.toLower chatType) [
   "basic"     # Basic implementation, no web stuff involved
   "webkit"    # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
   "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
 ];
 
+assert builtins.isBool voiceMessagesSupport;
+assert builtins.isBool enablePlugins;
+
 mkDerivation rec {
   pname = "psi-plus";
   version = "1.5.1520";
@@ -36,7 +39,7 @@ mkDerivation rec {
 
   cmakeFlags = [
     "-DCHAT_TYPE=${chatType}"
-    "-DENABLE_PLUGINS=ON"
+    "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
   ] ++ (
     assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
   );
