From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH to avoid omitting it
Date: Sat, 14 Jan 2023 18:43:51 +0000
Message-ID: <210744.patch.6613fb41db90@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744/commits/6613fb41db9015bed62b93a48fda9c3744ac3032
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0102c2fd1b6f..410d133aafe8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -98,6 +98,10 @@ stdenv.mkDerivation {
   '';
 
   postPatch = ''
+    substituteInPlace src/gui/kernel/qguiapplication.cpp \
+        --replace 'qgetenv("QT_QPA_PLATFORM_PLUGIN_PATH")' 'QByteArrayLiteral("@bin@/@qtPluginPrefix@/platforms")' \
+        --subst-var qtPluginPrefix \
+        --subst-var bin
     for prf in qml_plugin.prf qt_plugin.prf qt_docs.prf qml_module.prf create_cmake.prf; do
         substituteInPlace "mkspecs/features/$prf" \
             --subst-var qtPluginPrefix \
