From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] qt6.qtquicktimeline: init 6.2.0
Date: Sat, 16 Oct 2021 14:45:24 +0000
Message-ID: <141883.patch.8cd448e2852f@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/8cd448e2852fe61f7a61e2ed7e572a57958dc71d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/default.nix      |  1 +
 .../libraries/qt-6/modules/qtquicktimeline.nix       | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index a78e9c053871..ca2936d3bb19 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -132,6 +132,7 @@ let
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtshadertools = callPackage ../modules/qtshadertools.nix {};
       qtquick3d = callPackage ../modules/qtquick3d.nix {};
+      qtquicktimeline = callPackage ../modules/qtquicktimeline.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
       qtscxml = callPackage ../modules/qtscxml.nix {};
       qttools = callPackage ../modules/qttools.nix {};
diff --git a/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
new file mode 100644
index 000000000000..37132e5b4961
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquicktimeline.nix
@@ -0,0 +1,12 @@
+{ qtModule
+, qtbase
+, libglvnd, vulkan-headers # TODO should be inherited from qtbase
+, qtdeclarative # TODO verify
+}:
+
+qtModule {
+  pname = "qtquicktimeline";
+  qtInputs = [ qtbase qtdeclarative ];
+  buildInputs = [ libglvnd libxkbcommon vulkan-headers ];
+  outputs = [ "out" "dev" "bin" ];
+}
