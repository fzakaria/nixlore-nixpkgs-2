From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plotjuggler: init at 3.6.0
Date: Wed, 16 Nov 2022 14:01:34 +0000
Message-ID: <201492.patch.06e8d8f0ba72@nixpkgs.nixlore.dev>
In-Reply-To: <201492@nixpkgs.nixlore.dev>
References: <201492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201492/commits/06e8d8f0ba7289808cc0e3a811647d662cfe395e
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/plotjuggler/default.nix  | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/science/robotics/plotjuggler/default.nix

diff --git a/pkgs/applications/science/robotics/plotjuggler/default.nix b/pkgs/applications/science/robotics/plotjuggler/default.nix
new file mode 100644
index 000000000000..1af8679f7e31
--- /dev/null
+++ b/pkgs/applications/science/robotics/plotjuggler/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, cmake
+, extra-cmake-modules
+, fetchFromGitHub
+, mkDerivation
+, mosquitto
+, protobuf
+, qtbase
+, qtsvg
+, qtwebsockets
+, qtx11extras
+, zeromq
+, zstd
+}:
+
+mkDerivation rec {
+  pname = "PlotJuggler";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "facontidavide";
+    repo = "PlotJuggler";
+    rev = version;
+    sha256 = "sha256-b/0ttdTF5BFTSP6DGMUg0bziwJQ2SRK3fsTeKoxkzjc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    mosquitto
+    protobuf
+    qtbase
+    qtsvg
+    qtwebsockets
+    qtx11extras
+    zeromq
+    zstd
+  ];
+
+  # Remove executable bit from libraries so they don't get wrapped in wrap-qt-apps-hook
+  preFixup = ''
+    chmod -x $out/bin/*.dylib $out/bin/*.so
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.plotjuggler.io/";
+    description = "Fast, intuitive and extensible time series visualization tool.";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ bouk ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 753c5d237ff0..2c32d9a81c61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10623,6 +10623,8 @@ with pkgs;
 
   pastebinit = callPackage ../tools/misc/pastebinit { };
 
+  plotjuggler = libsForQt5.callPackage ../applications/science/robotics/plotjuggler { };
+
   pmacct = callPackage ../tools/networking/pmacct { };
 
   pmix = callPackage ../development/libraries/pmix { };
