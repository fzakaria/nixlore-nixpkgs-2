From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] qt6.qt5compat: init
Date: Sat, 16 Oct 2021 14:45:01 +0000
Message-ID: <141883.patch.9da3937a9f9f@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/9da3937a9f9f4a4b1286111f96c533c7ed818bbb
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/default.nix   |  1 +
 .../libraries/qt-6/modules/qt5compat.nix          | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qt5compat.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 802b6088f4f8..37982a235fad 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -187,6 +187,7 @@ let
       };
 
       qt3d = callPackage ../modules/qt3d.nix {};
+      qt5compat = callPackage ../modules/qt5compat.nix {};
       qtcharts = callPackage ../modules/qtcharts.nix {};
       qtconnectivity = callPackage ../modules/qtconnectivity.nix {};
       qtdeclarative = callPackage ../modules/qtdeclarative.nix {};
diff --git a/pkgs/development/libraries/qt-6/modules/qt5compat.nix b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
new file mode 100644
index 000000000000..93156d289110
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
@@ -0,0 +1,15 @@
+{ qtModule
+, qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, libiconv
+# FIXME Configure summary: qt5compat is not using libiconv. bug in qt6?
+, icu
+, openssl
+}:
+
+qtModule {
+  pname = "qt5compat";
+  qtInputs = [ qtbase ]; # TODO qtquick
+  buildInputs = [ libiconv icu openssl openssl.dev libglvnd libxkbcommon vulkan-headers ];
+  outputs = [ "out" "dev" ];
+}
