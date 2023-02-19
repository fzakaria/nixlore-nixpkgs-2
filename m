From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixelpulse2: init at 1.0.5
Date: Sun, 19 Feb 2023 20:36:12 +0000
Message-ID: <217223.patch.b27b253d7e00@nixpkgs.nixlore.dev>
In-Reply-To: <217223@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223/commits/b27b253d7e00343ea24cffd614798092b580eeff
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/pixelpulse2/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/pixelpulse2/default.nix

diff --git a/pkgs/applications/science/electronics/pixelpulse2/default.nix b/pkgs/applications/science/electronics/pixelpulse2/default.nix
new file mode 100644
index 000000000000..d4abb24243e2
--- /dev/null
+++ b/pkgs/applications/science/electronics/pixelpulse2/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libsmu
+, libusb
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pixelpulse2";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "pixelpulse2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yzkbUi8tsxpcqnz2DynB1x4Lmhe8ZlFGg1px7F98148=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsmu
+    libusb
+    qt5.qtbase
+    qt5.qtgraphicaleffects
+  ];
+
+  meta = with lib; {
+    description = "Pixelpulse2 is a user interface for analog systems exploration";
+    longDescription = "Add libsmu to services.udev.packages if you want to run this without root";
+    homepage = "https://wiki.analog.com/university/tools/m1k/overview";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ evils ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fff79317abcb..bc3b50228916 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37117,6 +37117,8 @@ with pkgs;
 
   pcb = callPackage ../applications/science/electronics/pcb { };
 
+  pixelpulse2 = callPackage ../applications/science/electronics/pixelpulse2 { };
+
   qucs = callPackage ../applications/science/electronics/qucs { };
 
   qucs-s = callPackage ../applications/science/electronics/qucs-s { };
