From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/7]_psi-plus:_Add_=E2=80=9CchatType=E2=80=9D_build_opti?= =?utf-8?q?on?=
Date: Fri, 09 Jul 2021 02:06:49 +0000
Message-ID: <129710.patch.d0a4e3f82a89@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/d0a4e3f82a89f83fca157502f68baec021593cd7
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Psi+ supports these three options for chat log:

1. Basic (without any web stuff involved)
2. WebKit
3. QtWebEngine
---
 .../instant-messengers/psi-plus/default.nix   | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index c180cdb4e01f..4d45681f691e 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -1,5 +1,5 @@
 { lib, mkDerivation, fetchFromGitHub, cmake
-, qtbase, qtmultimedia, qtx11extras, qttools, qtwebengine
+, qtbase, qtmultimedia, qtx11extras, qttools
 , libidn, qca-qt5, libXScrnSaver, hunspell
 , libsecret, libgcrypt, libotr, html-tidy, libgpgerror, libsignal-protocol-c
 , usrsctp
@@ -7,8 +7,20 @@
 # Voice messages
 , voiceMessagesSupport ? true
 , gst_all_1
+
+, chatType ? "basic" # See the assertion below for available options
+, qtwebkit
+, qtwebengine
 }:
 
+assert builtins.isBool voiceMessagesSupport;
+
+assert builtins.elem (lib.toLower chatType) [
+  "basic"     # Basic implementation, no web stuff involved
+  "webkit"    # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
+  "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
+];
+
 mkDerivation rec {
   pname = "psi-plus";
   version = "1.5.1520";
@@ -21,20 +33,24 @@ mkDerivation rec {
   };
 
   cmakeFlags = [
+    "-DCHAT_TYPE=${chatType}"
     "-DENABLE_PLUGINS=ON"
   ];
 
   nativeBuildInputs = [ cmake qttools ];
 
   buildInputs = [
-    qtbase qtmultimedia qtx11extras qtwebengine
+    qtbase qtmultimedia qtx11extras
     libidn qca-qt5 libXScrnSaver hunspell
     libsecret libgcrypt libotr html-tidy libgpgerror libsignal-protocol-c
     usrsctp
-  ] ++ lib.optionals voiceMessagesSupport [
+  ]
+  ++ lib.optionals voiceMessagesSupport [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-  ];
+  ]
+  ++ lib.optional (chatType == "webkit") qtwebkit
+  ++ lib.optional (chatType == "webengine") qtwebengine;
 
   preFixup = lib.optionalString voiceMessagesSupport ''
     qtWrapperArgs+=(
