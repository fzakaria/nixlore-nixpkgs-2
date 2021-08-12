From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] xc3sprog: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:25 +0000
Message-ID: <133653.patch.d8041d2084aa@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/d8041d2084aa47ba254f1c5595fa3c594878e284
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/embedded/xc3sprog/default.nix | 26 +++++++++++++++++++
 .../tools/misc/xc3sprog/default.nix           | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/embedded/xc3sprog/default.nix
 delete mode 100644 pkgs/development/tools/misc/xc3sprog/default.nix

diff --git a/pkgs/development/embedded/xc3sprog/default.nix b/pkgs/development/embedded/xc3sprog/default.nix
new file mode 100644
index 000000000000..b9785bac7c5c
--- /dev/null
+++ b/pkgs/development/embedded/xc3sprog/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchsvn, cmake, libusb-compat-0_1, libftdi }:
+
+# The xc3sprog project doesn't seem to make proper releases, they only put out
+# prebuilt binary subversion snapshots on sourceforge.
+
+stdenv.mkDerivation rec {
+  version = "787";
+  pname = "xc3sprog";
+
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/xc3sprog/code/trunk";
+    sha256 = "1rfhms3i7375kdlg0sdg5k52ix3xv5llj2dr30vamyg7pk74y8rx";
+    rev = version;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libusb-compat-0_1 libftdi ];
+
+  meta = with lib; {
+    description = "Command-line tools for programming FPGAs, microcontrollers and PROMs via JTAG";
+    homepage = "http://xc3sprog.sourceforge.net/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/development/tools/misc/xc3sprog/default.nix b/pkgs/development/tools/misc/xc3sprog/default.nix
deleted file mode 100644
index b9785bac7c5c..000000000000
--- a/pkgs/development/tools/misc/xc3sprog/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchsvn, cmake, libusb-compat-0_1, libftdi }:
-
-# The xc3sprog project doesn't seem to make proper releases, they only put out
-# prebuilt binary subversion snapshots on sourceforge.
-
-stdenv.mkDerivation rec {
-  version = "787";
-  pname = "xc3sprog";
-
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/xc3sprog/code/trunk";
-    sha256 = "1rfhms3i7375kdlg0sdg5k52ix3xv5llj2dr30vamyg7pk74y8rx";
-    rev = version;
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ libusb-compat-0_1 libftdi ];
-
-  meta = with lib; {
-    description = "Command-line tools for programming FPGAs, microcontrollers and PROMs via JTAG";
-    homepage = "http://xc3sprog.sourceforge.net/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35788a325301..4c9ed9ceabe2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14650,7 +14650,7 @@ with pkgs;
 
   webdis = callPackage ../development/tools/database/webdis { };
 
-  xc3sprog = callPackage ../development/tools/misc/xc3sprog { };
+  xc3sprog = callPackage ../development/embedded/xc3sprog { };
 
   xcb-imdkit = callPackage ../development/libraries/xcb-imdkit { };
 
