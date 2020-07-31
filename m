From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] enlightenment.ephoto: move to pkgs/desktops/enlightenment/ephoto/
Date: Fri, 31 Jul 2020 13:09:21 +0000
Message-ID: <94336.patch.57986d0a4a32@nixpkgs.nixlore.dev>
In-Reply-To: <94336@nixpkgs.nixlore.dev>
References: <94336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94336/commits/57986d0a4a324fe6d86e7dd5eca15e089db5ef06
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix       |  2 +-
 pkgs/desktops/enlightenment/ephoto.nix        | 30 -------------------
 .../desktops/enlightenment/ephoto/default.nix | 30 +++++++++++++++++++
 3 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/desktops/enlightenment/ephoto.nix
 create mode 100644 pkgs/desktops/enlightenment/ephoto/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 2c68a9841ea5..5c6a64b1f33d 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -10,5 +10,5 @@
   econnman = callPackage ./econnman { };
   terminology = callPackage ./terminology { };
   rage = callPackage ./rage { };
-  ephoto = callPackage ./ephoto.nix { };
+  ephoto = callPackage ./ephoto { };
 }
diff --git a/pkgs/desktops/enlightenment/ephoto.nix b/pkgs/desktops/enlightenment/ephoto.nix
deleted file mode 100644
index 36719200c761..000000000000
--- a/pkgs/desktops/enlightenment/ephoto.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, efl, pcre, mesa, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "ephoto";
-  version = "1.5";
-
-  src = fetchurl {
-    url = "http://www.smhouston.us/stuff/${pname}-${version}.tar.gz";
-    sha256 = "09kraa5zz45728h2dw1ssh23b87j01bkfzf977m48y1r507sy3vb";
-  };
-
-  nativeBuildInputs = [
-    pkgconfig
-    mesa.dev # otherwise pkg-config does not find gbm
-    makeWrapper
-  ];
-
-  buildInputs = [
-    efl
-    pcre
-  ];
-
-  meta = {
-    description = "Image viewer and editor written using the Enlightenment Foundation Libraries";
-    homepage = "https://smhouston.us/projects/ephoto/";
-    license = stdenv.lib.licenses.bsd2;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/desktops/enlightenment/ephoto/default.nix b/pkgs/desktops/enlightenment/ephoto/default.nix
new file mode 100644
index 000000000000..36719200c761
--- /dev/null
+++ b/pkgs/desktops/enlightenment/ephoto/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, pkgconfig, efl, pcre, mesa, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "ephoto";
+  version = "1.5";
+
+  src = fetchurl {
+    url = "http://www.smhouston.us/stuff/${pname}-${version}.tar.gz";
+    sha256 = "09kraa5zz45728h2dw1ssh23b87j01bkfzf977m48y1r507sy3vb";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    mesa.dev # otherwise pkg-config does not find gbm
+    makeWrapper
+  ];
+
+  buildInputs = [
+    efl
+    pcre
+  ];
+
+  meta = {
+    description = "Image viewer and editor written using the Enlightenment Foundation Libraries";
+    homepage = "https://smhouston.us/projects/ephoto/";
+    license = stdenv.lib.licenses.bsd2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.romildo ];
+  };
+}
