From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH to avoid omitting it
Date: Sat, 14 Jan 2023 18:43:52 +0000
Message-ID: <210744.patch.e6804c1a96ca@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744/commits/e6804c1a96cacdec21560325bcecd075971ae200
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 93801ae51a3f..f644d214b2a0 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -197,6 +197,10 @@ stdenv.mkDerivation rec {
 
   # https://bugreports.qt.io/browse/QTBUG-97568
   postPatch = ''
+    substituteInPlace src/gui/kernel/qguiapplication.cpp \
+        --replace 'qgetenv("QT_QPA_PLATFORM_PLUGIN_PATH")' 'QByteArrayLiteral("@bin@/@qtPluginPrefix@/platforms")' \
+        --subst-var qtPluginPrefix \
+        --subst-var bin
     substituteInPlace src/corelib/CMakeLists.txt --replace /bin/ls ${coreutils}/bin/ls
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace cmake/QtAutoDetect.cmake --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
