From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] qt6.qtpositioning: init at 6.2.2
Date: Sat, 16 Oct 2021 14:46:00 +0000
Message-ID: <141883.patch.007d3b862a42@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/007d3b862a42bcf04833ee9cb1f0e499ceedb71e
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            |  1 +
 .../libraries/qt-6/modules/qtpositioning.nix  | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtpositioning.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 2835520921ae..b5ed7bde4769 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -111,6 +111,7 @@ let
       };
 
       qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
+      qtpositioning = callPackage ../modules/qtpositioning.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
       qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
diff --git a/pkgs/development/libraries/qt-6/modules/qtpositioning.nix b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
new file mode 100644
index 000000000000..df53de8eb817
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtpositioning.nix
@@ -0,0 +1,38 @@
+{ qtModule
+, qtbase
+, libwebp
+, jasper
+, libmng
+, zlib
+, pkg-config
+, openssl
+, qtserialport
+, qtdeclarative
+
+, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
+}:
+
+qtModule {
+  pname = "qtpositioning";
+  qtInputs = [ qtbase qtserialport ];
+  #buildInputs = [ libwebp jasper libmng zlib libglvnd libxkbcommon vulkan-headers ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    # FIXME should be propagated by qtbase
+    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
+  ];
+  # FIXME qt6: set this automatically
+  preConfigure = ''
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}:${qtserialport.dev}"
+  '';
+  outputs = [ "out" "dev" "bin" ];
+}
+
+/*
+-- The following OPTIONAL packages have not been found:
+
+ * Qt6QmlCompilerPlus
+ * Gypsy
+ * Gconf
+*/
