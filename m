From: "Kovacsics Robert" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] spacenav: Move misc/spacenav to tools/inputmethods/
Date: Thu, 30 Jul 2020 13:27:22 +0000
Message-ID: <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/9283e339e47ff217ba04a148f6df1653628c8bc2
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/spacenav/libspnav.nix                | 14 --------------
 pkgs/misc/spacenav/spacenavd.nix               | 13 -------------
 pkgs/misc/spacenav/spnavcfg.nix                | 16 ----------------
 pkgs/tools/inputmethods/spacenav/libspnav.nix  | 14 ++++++++++++++
 pkgs/tools/inputmethods/spacenav/spacenavd.nix | 13 +++++++++++++
 pkgs/tools/inputmethods/spacenav/spnavcfg.nix  | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                |  8 ++++----
 7 files changed, 47 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/misc/spacenav/libspnav.nix
 delete mode 100644 pkgs/misc/spacenav/spacenavd.nix
 delete mode 100644 pkgs/misc/spacenav/spnavcfg.nix
 create mode 100644 pkgs/tools/inputmethods/spacenav/libspnav.nix
 create mode 100644 pkgs/tools/inputmethods/spacenav/spacenavd.nix
 create mode 100644 pkgs/tools/inputmethods/spacenav/spnavcfg.nix

diff --git a/pkgs/misc/spacenav/libspnav.nix b/pkgs/misc/spacenav/libspnav.nix
deleted file mode 100644
index bc8411eec971..000000000000
--- a/pkgs/misc/spacenav/libspnav.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, fetchurl, xorg }:
-
-stdenv.mkDerivation {
-  pname = "libspnav";
-  version = "0.2.3";
-  src = fetchFromGitHub {
-    owner = "FreeSpacenav";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "xxx";
-  };
-  buildInputs = [ xorg.libX11 ];
-}
-
diff --git a/pkgs/misc/spacenav/spacenavd.nix b/pkgs/misc/spacenav/spacenavd.nix
deleted file mode 100644
index 941670a8a24a..000000000000
--- a/pkgs/misc/spacenav/spacenavd.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ stdenv, fetchurl, xorg }:
-
-stdenv.mkDerivation {
-  pname = "spacenavd";
-  version = "0.7.1";
-  src = fetchFromGitHub {
-    owner = "FreeSpacenav";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "xxx";
-  buildInputs = [ xorg.libX11 ];
-}
-
diff --git a/pkgs/misc/spacenav/spnavcfg.nix b/pkgs/misc/spacenav/spnavcfg.nix
deleted file mode 100644
index 3a0606a1e28a..000000000000
--- a/pkgs/misc/spacenav/spnavcfg.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, fetchurl, xorg, pkg-config, gtk2 }:
-
-stdenv.mkDerivation {
-  pname = "spnavcfg";
-  version = "0.3";
-  src = fetchFromGitHub {
-    owner = "FreeSpacenav";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "xxx";
-  buildInputs = [ xorg.libX11 pkg-config gtk2 ];
-  preConfigure = ''
-    substituteInPlace Makefile.in --replace 4775 0775
-  '';
-}
-
diff --git a/pkgs/tools/inputmethods/spacenav/libspnav.nix b/pkgs/tools/inputmethods/spacenav/libspnav.nix
new file mode 100644
index 000000000000..bc8411eec971
--- /dev/null
+++ b/pkgs/tools/inputmethods/spacenav/libspnav.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchurl, xorg }:
+
+stdenv.mkDerivation {
+  pname = "libspnav";
+  version = "0.2.3";
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
+  };
+  buildInputs = [ xorg.libX11 ];
+}
+
diff --git a/pkgs/tools/inputmethods/spacenav/spacenavd.nix b/pkgs/tools/inputmethods/spacenav/spacenavd.nix
new file mode 100644
index 000000000000..941670a8a24a
--- /dev/null
+++ b/pkgs/tools/inputmethods/spacenav/spacenavd.nix
@@ -0,0 +1,13 @@
+{ stdenv, fetchurl, xorg }:
+
+stdenv.mkDerivation {
+  pname = "spacenavd";
+  version = "0.7.1";
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
+  buildInputs = [ xorg.libX11 ];
+}
+
diff --git a/pkgs/tools/inputmethods/spacenav/spnavcfg.nix b/pkgs/tools/inputmethods/spacenav/spnavcfg.nix
new file mode 100644
index 000000000000..3a0606a1e28a
--- /dev/null
+++ b/pkgs/tools/inputmethods/spacenav/spnavcfg.nix
@@ -0,0 +1,16 @@
+{ stdenv, fetchurl, xorg, pkg-config, gtk2 }:
+
+stdenv.mkDerivation {
+  pname = "spnavcfg";
+  version = "0.3";
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
+  buildInputs = [ xorg.libX11 pkg-config gtk2 ];
+  preConfigure = ''
+    substituteInPlace Makefile.in --replace 4775 0775
+  '';
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 359c3556263b..f68e923a7244 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2682,6 +2682,10 @@ in
   skktools = callPackage ../tools/inputmethods/skk/skktools { };
   skk-dicts = callPackage ../tools/inputmethods/skk/skk-dicts { };
 
+  spacenavd = callPackage ../tools/inputmethods/spacenav/spacenavd.nix {};
+  libspnav = callPackage ../tools/inputmethods/spacenav/libspnav.nix {};
+  spnavcfg = callPackage ../tools/inputmethods/spacenav/spnavcfg.nix {};
+
   libkkc-data = callPackage ../data/misc/libkkc-data {
     inherit (pythonPackages) marisa;
   };
@@ -27246,8 +27250,4 @@ in
   gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
 
   navidrome = callPackage ../servers/misc/navidrome {};
-
-  spacenavd = callPackage ../misc/spacenav/spacenavd.nix {};
-  libspnav = callPackage ../misc/spacenav/libspnav.nix {};
-  spnavcfg = callPackage ../misc/spacenav/spnavcfg.nix {};
 }
