From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] enlightenment.econnman: move to pkgs/desktops/enlightenment/econnman/
Date: Fri, 31 Jul 2020 13:09:18 +0000
Message-ID: <94336.patch.0f2bbb850dfc@nixpkgs.nixlore.dev>
In-Reply-To: <94336@nixpkgs.nixlore.dev>
References: <94336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94336/commits/0f2bbb850dfc89018e4c4d51d2aea1efea268844
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/default.nix       |  2 +-
 pkgs/desktops/enlightenment/econnman.nix      | 29 -------------------
 .../enlightenment/econnman/default.nix        | 29 +++++++++++++++++++
 3 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/desktops/enlightenment/econnman.nix
 create mode 100644 pkgs/desktops/enlightenment/econnman/default.nix

diff --git a/pkgs/desktops/enlightenment/default.nix b/pkgs/desktops/enlightenment/default.nix
index 2dd19ce146b2..36b53c3c9a09 100644
--- a/pkgs/desktops/enlightenment/default.nix
+++ b/pkgs/desktops/enlightenment/default.nix
@@ -7,7 +7,7 @@
   enlightenment = callPackage ./enlightenment { };
 
   #### APPLICATIONS
-  econnman = callPackage ./econnman.nix { };
+  econnman = callPackage ./econnman { };
   terminology = callPackage ./terminology.nix { };
   rage = callPackage ./rage.nix { };
   ephoto = callPackage ./ephoto.nix { };
diff --git a/pkgs/desktops/enlightenment/econnman.nix b/pkgs/desktops/enlightenment/econnman.nix
deleted file mode 100644
index 1979b4518a70..000000000000
--- a/pkgs/desktops/enlightenment/econnman.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, efl, python3Packages, dbus, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "econnman";
-  version = "1.1";
-
-  src = fetchurl {
-    url = "http://download.enlightenment.org/rel/apps/econnman/${pname}-${version}.tar.gz";
-    sha256 = "057pwwavlvrrq26bncqnfrf449zzaim0zq717xv86av4n940gwv0";
-  };
-
-  nativeBuildInputs = [ makeWrapper pkgconfig python3Packages.wrapPython ];
-
-  buildInputs = [ efl python3Packages.python dbus ];
-
-  pythonPath = [ python3Packages.pythonefl python3Packages.dbus-python ];
-
-  postInstall = ''
-    wrapPythonPrograms
-  '';
-
-  meta = {
-    description = "A user interface for the connman network connection manager";
-    homepage = "https://enlightenment.org/";
-    license = stdenv.lib.licenses.lgpl3;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx romildo ];
-  };
-}
diff --git a/pkgs/desktops/enlightenment/econnman/default.nix b/pkgs/desktops/enlightenment/econnman/default.nix
new file mode 100644
index 000000000000..1979b4518a70
--- /dev/null
+++ b/pkgs/desktops/enlightenment/econnman/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, pkgconfig, efl, python3Packages, dbus, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "econnman";
+  version = "1.1";
+
+  src = fetchurl {
+    url = "http://download.enlightenment.org/rel/apps/econnman/${pname}-${version}.tar.gz";
+    sha256 = "057pwwavlvrrq26bncqnfrf449zzaim0zq717xv86av4n940gwv0";
+  };
+
+  nativeBuildInputs = [ makeWrapper pkgconfig python3Packages.wrapPython ];
+
+  buildInputs = [ efl python3Packages.python dbus ];
+
+  pythonPath = [ python3Packages.pythonefl python3Packages.dbus-python ];
+
+  postInstall = ''
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "A user interface for the connman network connection manager";
+    homepage = "https://enlightenment.org/";
+    license = stdenv.lib.licenses.lgpl3;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = with stdenv.lib.maintainers; [ matejc tstrobel ftrvxmtrx romildo ];
+  };
+}
