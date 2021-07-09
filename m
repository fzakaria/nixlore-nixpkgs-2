From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/7]_psi-plus:_Add_=E2=80=9CenablePsiMedia=E2=80=9D_buil?= =?utf-8?q?d_option?=
Date: Fri, 09 Jul 2021 02:06:52 +0000
Message-ID: <129710.patch.b486e6103ad8@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/b486e6103ad8238569cd5c1ca942c6c336b34199
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/psi-plus/default.nix   | 35 ++++++++++++-------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 8f1dfdba63ef..a6a27c7fc0f0 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -14,6 +14,9 @@
 , voiceMessagesSupport ? true
 , gst_all_1
 
+, enablePsiMedia ? false
+, pkg-config
+
 , extraCmakeFlags ? [] # In addition to existing ones
 }:
 
@@ -25,6 +28,8 @@ assert builtins.elem (lib.toLower chatType) [
 
 assert builtins.isBool voiceMessagesSupport;
 assert builtins.isBool enablePlugins;
+assert builtins.isBool enablePsiMedia;
+assert enablePsiMedia -> enablePlugins;
 
 mkDerivation rec {
   pname = "psi-plus";
@@ -40,24 +45,28 @@ mkDerivation rec {
   cmakeFlags = [
     "-DCHAT_TYPE=${chatType}"
     "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
+    "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
   ] ++ (
     assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
   );
 
-  nativeBuildInputs = [ cmake qttools ];
+  nativeBuildInputs =
+    [ cmake qttools ]
+    ++ lib.optional enablePsiMedia pkg-config;
 
-  buildInputs = [
-    qtbase qtmultimedia qtx11extras
-    libidn qca-qt5 libXScrnSaver hunspell
-    libsecret libgcrypt libotr html-tidy libgpgerror libsignal-protocol-c
-    usrsctp
-  ]
-  ++ lib.optionals voiceMessagesSupport [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ]
-  ++ lib.optional (chatType == "webkit") qtwebkit
-  ++ lib.optional (chatType == "webengine") qtwebengine;
+  buildInputs =
+    [
+      qtbase qtmultimedia qtx11extras
+      libidn qca-qt5 libXScrnSaver hunspell
+      libsecret libgcrypt libotr html-tidy libgpgerror libsignal-protocol-c
+      usrsctp
+    ]
+    ++ lib.optionals voiceMessagesSupport [
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+    ]
+    ++ lib.optional (chatType == "webkit") qtwebkit
+    ++ lib.optional (chatType == "webengine") qtwebengine;
 
   preFixup = lib.optionalString voiceMessagesSupport ''
     qtWrapperArgs+=(
