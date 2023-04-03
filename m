From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] qt6.qtquickeffectmaker: init at 6.5.0
Date: Mon, 03 Apr 2023 11:42:34 +0000
Message-ID: <224469.patch.5e316e49ddd4@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469/commits/5e316e49ddd41b040ec3068151a06da797823533
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix              | 2 ++
 .../libraries/qt-6/modules/qtquickeffectmaker.nix        | 9 +++++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index e8dfdbb7df02..d59ff4fcc3b9 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -68,6 +68,7 @@ let
         qtserialport
         qtshadertools
         qtquick3d
+        qtquickeffectmaker
         qtsvg
         qtscxml
         qttools
@@ -108,6 +109,7 @@ let
       };
       qtquick3d = callPackage ./modules/qtquick3d.nix { };
       qtquick3dphysics = callPackage ./modules/qtquick3dphysics.nix { };
+      qtquickeffectmaker = callPackage ./modules/qtquickeffectmaker.nix { };
       qtquicktimeline = callPackage ./modules/qtquicktimeline.nix { };
       qtremoteobjects = callPackage ./modules/qtremoteobjects.nix { };
       qtsvg = callPackage ./modules/qtsvg.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
new file mode 100644
index 000000000000..c86fc92218f3
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
@@ -0,0 +1,9 @@
+{ qtModule
+, qtbase
+, qtquick3d
+}:
+
+qtModule {
+  pname = "qtquickeffectmaker";
+  qtInputs = [ qtbase qtquick3d ];
+}
