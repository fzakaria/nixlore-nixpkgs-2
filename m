From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] qt6.qtlocation: init at 6.5.0
Date: Mon, 03 Apr 2023 11:42:33 +0000
Message-ID: <224469.patch.4769460fb3cd@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469/commits/4769460fb3cddb5c02ab78cb611658e845c89d60
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix            |  2 ++
 pkgs/development/libraries/qt-6/modules/qtlocation.nix | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtlocation.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index d9dff4d8f33c..e8dfdbb7df02 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -58,6 +58,7 @@ let
         qtdeclarative
         qtdoc
         qtimageformats
+        qtlocation
         qtlottie
         qtmultimedia
         qtnetworkauth
@@ -90,6 +91,7 @@ let
       qthttpserver = callPackage ./modules/qthttpserver.nix { };
       qtimageformats = callPackage ./modules/qtimageformats.nix { };
       qtlanguageserver = callPackage ./modules/qtlanguageserver.nix { };
+      qtlocation = callPackage ./modules/qtlocation.nix { };
       qtlottie = callPackage ./modules/qtlottie.nix { };
       qtmultimedia = callPackage ./modules/qtmultimedia.nix {
         inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi;
diff --git a/pkgs/development/libraries/qt-6/modules/qtlocation.nix b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
new file mode 100644
index 000000000000..751a2e0915a3
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtlocation.nix
@@ -0,0 +1,10 @@
+{ qtModule
+, qtbase
+, qtdeclarative
+, qtpositioning
+}:
+
+qtModule {
+  pname = "qtlocation";
+  qtInputs = [ qtbase qtdeclarative qtpositioning ];
+}
