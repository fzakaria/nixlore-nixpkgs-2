From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] qt6.qtquick3dphysics: init at 6.4.0
Date: Thu, 29 Sep 2022 12:12:10 +0000
Message-ID: <193511.patch.f1b15aebd249@nixpkgs.nixlore.dev>
In-Reply-To: <193511@nixpkgs.nixlore.dev>
References: <193511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193511/commits/f1b15aebd249a7e791f04e1906207f485303460c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix              | 1 +
 .../libraries/qt-6/modules/qtquick3dphysics.nix          | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 22012a42f3cd..7615c4f90431 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -73,6 +73,7 @@ let
       qtshadertools = callPackage ./modules/qtshadertools.nix { };
       qtspeech = callPackage ./modules/qtspeech.nix { };
       qtquick3d = callPackage ./modules/qtquick3d.nix { };
+      qtquick3dphysics = callPackage ./modules/qtquick3dphysics.nix { };
       qtquicktimeline = callPackage ./modules/qtquicktimeline.nix { };
       qtremoteobjects = callPackage ./modules/qtremoteobjects.nix { };
       qtsvg = callPackage ./modules/qtsvg.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
new file mode 100644
index 000000000000..5ace804fe4c5
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
@@ -0,0 +1,9 @@
+{ qtModule
+, qtbase
+, qtquick3d
+}:
+
+qtModule {
+  pname = "qtquick3dphysics";
+  qtInputs = [ qtbase qtquick3d ];
+}
