From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticfocuser-ng: init at 1.0-rc
Date: Mon, 03 Apr 2023 15:47:30 +0000
Message-ID: <224488.patch.9298d116ba3a@nixpkgs.nixlore.dev>
In-Reply-To: <224488@nixpkgs.nixlore.dev>
References: <224488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224488/commits/9298d116ba3ad8bcb56b94c4f7aa74758b77ba7f
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/pololu-tic/default.nix           | 34 +++++++++++++++
 .../development/libraries/libusbp/default.nix | 35 +++++++++++++++
 .../astronomy/ticfocuser-ng/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++
 4 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/embedded/pololu-tic/default.nix
 create mode 100644 pkgs/development/libraries/libusbp/default.nix
 create mode 100644 pkgs/development/libraries/science/astronomy/ticfocuser-ng/default.nix

diff --git a/pkgs/development/embedded/pololu-tic/default.nix b/pkgs/development/embedded/pololu-tic/default.nix
new file mode 100644
index 000000000000..bc37bdfb0280
--- /dev/null
+++ b/pkgs/development/embedded/pololu-tic/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, libusbp
+, cmake
+, pkg-config
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pololu-tic";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "pololu";
+    repo = "pololu-tic-software";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-C/v5oaC5zZwm+j9CbFaDW+ebzHxPVb8kZLg9c0HyPbc=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ cmake pkg-config qt5.wrapQtAppsHook ];
+  propagatedBuildInputs = [ libusbp ];
+  buildInputs = [ qt5.qtbase ];
+
+  meta = with lib; {
+    homepage = "https://github.com/pololu/pololu-tic-software";
+    description = "Pololu Tic stepper motor controller software";
+    platforms = platforms.all;
+    license = licenses.cc-by-sa-30;
+    maintainers = with maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/development/libraries/libusbp/default.nix b/pkgs/development/libraries/libusbp/default.nix
new file mode 100644
index 000000000000..dc3c280c20a6
--- /dev/null
+++ b/pkgs/development/libraries/libusbp/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, udev
+, cmake
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libusbp";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "pololu";
+    repo = "libusbp";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-60xpJ97GlqEcy2+pxGNGPfWDnbIFGoPXJijaErOBXQs=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  propagatedBuildInputs = [ udev ];
+
+  meta = with lib; {
+    homepage = "https://github.com/pololu/libusbp";
+    description = "Pololu USB Library (also known as libusbp)";
+    longDescription = ''
+      libusbp is a cross-platform C library for accessing USB devices
+    '';
+    platforms = platforms.all;
+    license = licenses.cc-by-sa-30;
+    maintainers = with maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/development/libraries/science/astronomy/ticfocuser-ng/default.nix b/pkgs/development/libraries/science/astronomy/ticfocuser-ng/default.nix
new file mode 100644
index 000000000000..f9f5be730927
--- /dev/null
+++ b/pkgs/development/libraries/science/astronomy/ticfocuser-ng/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pololu-tic
+, cmake
+, pkg-config
+, indilib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ticfocuser-ng";
+  version = "1.0-rc";
+
+  src = fetchFromGitHub {
+    owner = "sebo-b";
+    repo = "TicFocuser-ng";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-rt9KkZ7idRTwsnJp1JYjkBuAw4P6BIz3jna/mKRhpjQ=";
+  };
+
+  patches = [ ./driver_xml.patch ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  propagatedBuildInputs = [ pololu-tic ];
+  buildInputs = [ indilib ];
+
+  cmakeFlags = [
+  ];
+
+  postPatch = ''
+    export cmakeFlags="$cmakeFlags
+      -DINDI_DATA_DIR=$out/share/indi/
+    "
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/sebo-b/TicFocuser-ng";
+    description = "INDI Driver for USB focuser based on Pololu Tic controller";
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7c62d3ee5c0..af160c62da68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11133,6 +11133,8 @@ with pkgs;
   platformio = if stdenv.isLinux then platformioPackages.platformio-chrootenv else platformioPackages.platformio-core;
   platformio-core = platformioPackages.platformio-core;
 
+  pololu-tic = callPackage ../development/embedded/pololu-tic { };
+
   platinum-searcher = callPackage ../tools/text/platinum-searcher { };
 
   playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
@@ -22177,6 +22179,8 @@ with pkgs;
     udev = systemdMinimal;
   };
 
+  libusbp = callPackage ../development/libraries/libusbp { };
+
   libusbgx = callPackage ../development/libraries/libusbgx { };
 
   libusbmuxd = callPackage ../development/libraries/libusbmuxd { };
@@ -37990,6 +37994,8 @@ with pkgs;
 
   stellarsolver = libsForQt5.callPackage ../development/libraries/science/astronomy/stellarsolver { };
 
+  ticfocuser-ng = callPackage ../development/libraries/science/astronomy/ticfocuser-ng { };
+
   astrolabe-generator = callPackage ../applications/science/astronomy/astrolabe-generator { };
 
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip { };
