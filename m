From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6.examples.qtdeclarative.qml-i18n: init
Date: Mon, 06 Feb 2023 14:00:55 +0000
Message-ID: <214943.patch.bca70f06c483@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943/commits/bca70f06c48387807d3d7fffa1b158686efa84a6
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix   |  3 ++
 .../qt-6/examples/qtdeclarative/qml-i18n.nix  | 32 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/examples/qtdeclarative/qml-i18n.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index d41e1441cdaa..db193388dd79 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -162,6 +162,9 @@ let
         qtbase = {
           i18n = callPackage ./examples/qtbase/i18n.nix { };
         };
+        qtdeclarative = {
+          qml-i18n = callPackage ./examples/qtdeclarative/qml-i18n.nix { };
+        };
       };
     };
 
diff --git a/pkgs/development/libraries/qt-6/examples/qtdeclarative/qml-i18n.nix b/pkgs/development/libraries/qt-6/examples/qtdeclarative/qml-i18n.nix
new file mode 100644
index 000000000000..644c94f7424d
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/examples/qtdeclarative/qml-i18n.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, qtbase
+, qtdeclarative
+, qmake
+, qttools
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtdeclarative-example-qml-i18n";
+  # src is a tar.xz file
+  inherit (qtdeclarative) version src;
+  postPatch = ''
+    cd examples/qml/qml-i18n
+  '';
+  # fix default install location: ${qtbase.out}/examples/
+  installPhase = ''
+    runHook preInstall
+    install -Dm 555 qml-i18n $out/bin/qml-i18n
+    runHook postInstall
+  '';
+  nativeBuildInputs = [
+    qmake
+    qttools
+    wrapQtAppsHook
+  ];
+  buildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+}
