From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dialog: 1.3-2210306 -> 1.3-2210324
Date: Sun, 25 Apr 2021 19:01:22 +0000
Message-ID: <120625.patch.3a7af6de81ee@nixpkgs.nixlore.dev>
In-Reply-To: <120625@nixpkgs.nixlore.dev>
References: <120625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120625/commits/3a7af6de81eedf4de73b6487e92a88babcb03f6b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/dialog/default.nix | 40 ------------------
 pkgs/tools/misc/dialog/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 43 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/dialog/default.nix
 create mode 100644 pkgs/tools/misc/dialog/default.nix

diff --git a/pkgs/development/tools/misc/dialog/default.nix b/pkgs/development/tools/misc/dialog/default.nix
deleted file mode 100644
index dca8d9666af5..000000000000
--- a/pkgs/development/tools/misc/dialog/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, ncurses
-, withLibrary ? false, libtool
-, unicodeSupport ? true
-, enableShared ? !stdenv.isDarwin
-}:
-
-assert withLibrary -> libtool != null;
-assert unicodeSupport -> ncurses.unicode && ncurses != null;
-
-stdenv.mkDerivation rec {
-  pname = "dialog";
-  version = "1.3-20210306";
-
-  src = fetchurl {
-    url = "ftp://ftp.invisible-island.net/dialog/${pname}-${version}.tgz";
-    hash = "sha256-pz57YHtjX2PAICuzMTEG5wD5H+Sp9NJspwA/brK5yw8=";
-  };
-
-  buildInputs = [ ncurses ];
-
-  configureFlags = [
-    "--disable-rpath-hacks"
-    (lib.withFeature withLibrary "libtool")
-    "--with-ncurses${lib.optionalString unicodeSupport "w"}"
-    "--with-libtool-opts=${lib.optionalString enableShared "-shared"}"
-  ];
-
-  installTargets = [ "install${lib.optionalString withLibrary "-full"}" ];
-
-  meta = with lib; {
-    homepage = "https://invisible-island.net/dialog/dialog.html";
-    description = "Display dialog boxes from shell";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ AndersonTorres spacefrogg ];
-    platforms = ncurses.meta.platforms;
-  };
-}
diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
new file mode 100644
index 000000000000..744f55aed10b
--- /dev/null
+++ b/pkgs/tools/misc/dialog/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses
+, withLibrary ? false, libtool
+, unicodeSupport ? true
+, enableShared ? !stdenv.isDarwin
+}:
+
+assert withLibrary -> libtool != null;
+assert unicodeSupport -> ncurses.unicode && ncurses != null;
+
+stdenv.mkDerivation rec {
+  pname = "dialog";
+  version = "1.3-20210324";
+
+  src = fetchurl {
+    url = "ftp://ftp.invisible-island.net/dialog/${pname}-${version}.tgz";
+    hash = "sha256-AcLR4umvmwg+ogDKrQhP39pVF41bv05Cyf/0STUVFlM=";
+  };
+
+  buildInputs = [
+    ncurses
+  ];
+
+  configureFlags = [
+    "--disable-rpath-hacks"
+    (lib.withFeature withLibrary "libtool")
+    "--with-ncurses${lib.optionalString unicodeSupport "w"}"
+    "--with-libtool-opts=${lib.optionalString enableShared "-shared"}"
+  ];
+
+  installTargets = [ "install${lib.optionalString withLibrary "-full"}" ];
+
+  meta = with lib; {
+    homepage = "https://invisible-island.net/dialog/dialog.html";
+    description = "Display dialog boxes from shell";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ AndersonTorres spacefrogg ];
+    platforms = ncurses.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62d644faad88..c8a494924816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2264,7 +2264,7 @@ in
     inherit (haskellPackages) ghcWithPackages diagrams-builder;
   };
 
-  dialog = callPackage ../development/tools/misc/dialog { };
+  dialog = callPackage ../tools/misc/dialog { };
 
   dibbler = callPackage ../tools/networking/dibbler { };
 
