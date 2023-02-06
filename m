From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qt6.examples.qtbase.i18n: init
Date: Mon, 06 Feb 2023 14:00:54 +0000
Message-ID: <214943.patch.e786716a2e25@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943/commits/e786716a2e25a91c7af891ecf6fc5afab0481a62
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix   |  6 ++++
 .../libraries/qt-6/examples/qtbase/i18n.nix   | 30 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index a5bd65ad43bb..d41e1441cdaa 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -157,6 +157,12 @@ let
           fix_qmake_libtool = ./hooks/fix-qmake-libtool.sh;
         };
       } ./hooks/qmake-hook.sh;
+
+      examples = {
+        qtbase = {
+          i18n = callPackage ./examples/qtbase/i18n.nix { };
+        };
+      };
     };
 
   # TODO(@Artturin): convert to makeScopeWithSplicing
diff --git a/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix b/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix
new file mode 100644
index 000000000000..8a97a063ad30
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, qtbase
+, qmake
+, qttools
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtbase-example-i18n";
+  # src is a tar.xz file
+  inherit (qtbase) version src;
+  prePatch = ''
+    cd examples/widgets/tools/i18n
+  '';
+  # fix default install location: ${qtbase.out}/examples/
+  installPhase = ''
+    runHook preInstall
+    install -Dm 555 i18n $out/bin/i18n
+    runHook postInstall
+  '';
+  nativeBuildInputs = [
+    qmake
+    qttools
+    wrapQtAppsHook
+  ];
+  buildInputs = [
+    qtbase
+  ];
+}
