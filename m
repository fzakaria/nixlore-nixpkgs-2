From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] qt6.qtquick3d: init 6.2.0
Date: Sat, 16 Oct 2021 14:45:23 +0000
Message-ID: <141883.patch.cbf835db7e53@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/cbf835db7e53865921fb6a7508e71cc2bf0ab142
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/default.nix     |  1 +
 .../libraries/qt-6/modules/qtquick3d.nix            | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquick3d.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 985987db82a9..a78e9c053871 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -131,6 +131,7 @@ let
       qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtshadertools = callPackage ../modules/qtshadertools.nix {};
+      qtquick3d = callPackage ../modules/qtquick3d.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
       qtscxml = callPackage ../modules/qtscxml.nix {};
       qttools = callPackage ../modules/qttools.nix {};
diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
new file mode 100644
index 000000000000..a4e3992e55b1
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -0,0 +1,13 @@
+{ qtModule
+, qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, qtdeclarative # TODO verify
+, openssl
+}:
+
+qtModule {
+  pname = "qtquick3d";
+  qtInputs = [ qtbase qtdeclarative ];
+  buildInputs = [ openssl openssl.dev libglvnd libxkbcommon vulkan-headers ];
+  outputs = [ "out" "dev" "bin" ];
+}
