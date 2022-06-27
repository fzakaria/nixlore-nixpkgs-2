From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] xfe: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:07 +0000
Message-ID: <179279.patch.20acab1b9b83@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/20acab1b9b83bd534b5a311fbb1136b7f737fc47
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/xfe/default.nix             | 33 +++++++++++++++++++
 pkgs/applications/misc/xfe/default.nix        | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/applications/file-managers/xfe/default.nix
 delete mode 100644 pkgs/applications/misc/xfe/default.nix

diff --git a/pkgs/applications/file-managers/xfe/default.nix b/pkgs/applications/file-managers/xfe/default.nix
new file mode 100644
index 000000000000..d59b936608c8
--- /dev/null
+++ b/pkgs/applications/file-managers/xfe/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, fox, pkg-config, gettext, xlibsWrapper, gcc, intltool, file, libpng }:
+
+stdenv.mkDerivation rec {
+  pname = "xfe";
+  version = "1.42";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xfe/xfe-${version}.tar.gz";
+    sha256 = "1v1v0vcbnm30kpyd3rj8f56yh7lfnwy7nbs9785wi229b29fiqx1";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ fox gettext xlibsWrapper gcc intltool file libpng ];
+
+  preConfigure = ''
+    sed -i s,/usr/share/xfe,$out/share/xfe, src/xfedefs.h
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "MS-Explorer like file manager for X";
+    longDescription = ''
+      X File Explorer (Xfe) is an MS-Explorer like file manager for X.
+      It is based on the popular, but discontinued, X Win Commander, which was developed by Maxim Baranov.
+      Xfe aims to be the filemanager of choice for all the Unix addicts!
+    '';
+    homepage = "https://sourceforge.net/projects/xfe/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/misc/xfe/default.nix b/pkgs/applications/misc/xfe/default.nix
deleted file mode 100644
index d59b936608c8..000000000000
--- a/pkgs/applications/misc/xfe/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, fox, pkg-config, gettext, xlibsWrapper, gcc, intltool, file, libpng }:
-
-stdenv.mkDerivation rec {
-  pname = "xfe";
-  version = "1.42";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xfe/xfe-${version}.tar.gz";
-    sha256 = "1v1v0vcbnm30kpyd3rj8f56yh7lfnwy7nbs9785wi229b29fiqx1";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fox gettext xlibsWrapper gcc intltool file libpng ];
-
-  preConfigure = ''
-    sed -i s,/usr/share/xfe,$out/share/xfe, src/xfedefs.h
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "MS-Explorer like file manager for X";
-    longDescription = ''
-      X File Explorer (Xfe) is an MS-Explorer like file manager for X.
-      It is based on the popular, but discontinued, X Win Commander, which was developed by Maxim Baranov.
-      Xfe aims to be the filemanager of choice for all the Unix addicts!
-    '';
-    homepage = "https://sourceforge.net/projects/xfe/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ed76e7185b7..0c708c0a9ba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31030,7 +31030,7 @@ with pkgs;
   win-pvdrivers = callPackage ../applications/virtualization/driver/win-pvdrivers { };
   win-signed-gplpv-drivers = callPackage ../applications/virtualization/driver/win-signed-gplpv-drivers { };
 
-  xfe = callPackage ../applications/misc/xfe {
+  xfe = callPackage ../applications/file-managers/xfe {
     fox = fox_1_6;
   };
 
