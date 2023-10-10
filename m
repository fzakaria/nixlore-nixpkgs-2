From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dialog: migrate to by-name
Date: Tue, 10 Oct 2023 02:05:40 +0000
Message-ID: <260111.patch.e6dcf4527966@nixpkgs.nixlore.dev>
In-Reply-To: <260111@nixpkgs.nixlore.dev>
References: <260111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260111/commits/e6dcf4527966e569a490820c33cb53dafa579284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dialog/package.nix | 50 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/dialog/default.nix | 50 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/di/dialog/package.nix
 delete mode 100644 pkgs/tools/misc/dialog/default.nix

diff --git a/pkgs/by-name/di/dialog/package.nix b/pkgs/by-name/di/dialog/package.nix
new file mode 100644
index 000000000000..23f75bb1c994
--- /dev/null
+++ b/pkgs/by-name/di/dialog/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchurl
+, libtool
+, ncurses
+, enableShared ? !stdenv.isDarwin && !stdenv.hostPlatform.isStatic
+, unicodeSupport ? true
+, withLibrary ? true
+}:
+
+assert unicodeSupport -> ncurses.unicodeSupport;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dialog";
+  version = "1.3-20231002";
+
+  src = fetchurl {
+    url = "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz";
+    hash = "sha256-MVZAqwcZIl1cvKsTBYXAXweR/PBzBypf6UeZaaorgzs=";
+  };
+
+  nativeBuildInputs = lib.optionals withLibrary [
+    libtool
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  strictDeps = true;
+
+  configureFlags = [
+    "--disable-rpath-hacks"
+    "--${if withLibrary then "with" else "without"}-libtool"
+    "--with-libtool-opts=${lib.optionalString enableShared "-shared"}"
+    "--with-ncurses${lib.optionalString unicodeSupport "w"}"
+  ];
+
+  installTargets = [
+    "install${lib.optionalString withLibrary "-full"}"
+  ];
+
+  meta = {
+    homepage = "https://invisible-island.net/dialog/dialog.html";
+    description = "Display dialog boxes from shell";
+    license = lib.licenses.lgpl21Plus;
+    mainProgram = "dialog";
+    maintainers = with lib.maintainers; [ AndersonTorres spacefrogg ];
+    inherit (ncurses.meta) platforms;
+  };
+})
diff --git a/pkgs/tools/misc/dialog/default.nix b/pkgs/tools/misc/dialog/default.nix
deleted file mode 100644
index 23f75bb1c994..000000000000
--- a/pkgs/tools/misc/dialog/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, libtool
-, ncurses
-, enableShared ? !stdenv.isDarwin && !stdenv.hostPlatform.isStatic
-, unicodeSupport ? true
-, withLibrary ? true
-}:
-
-assert unicodeSupport -> ncurses.unicodeSupport;
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dialog";
-  version = "1.3-20231002";
-
-  src = fetchurl {
-    url = "https://invisible-island.net/archives/dialog/dialog-${finalAttrs.version}.tgz";
-    hash = "sha256-MVZAqwcZIl1cvKsTBYXAXweR/PBzBypf6UeZaaorgzs=";
-  };
-
-  nativeBuildInputs = lib.optionals withLibrary [
-    libtool
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  strictDeps = true;
-
-  configureFlags = [
-    "--disable-rpath-hacks"
-    "--${if withLibrary then "with" else "without"}-libtool"
-    "--with-libtool-opts=${lib.optionalString enableShared "-shared"}"
-    "--with-ncurses${lib.optionalString unicodeSupport "w"}"
-  ];
-
-  installTargets = [
-    "install${lib.optionalString withLibrary "-full"}"
-  ];
-
-  meta = {
-    homepage = "https://invisible-island.net/dialog/dialog.html";
-    description = "Display dialog boxes from shell";
-    license = lib.licenses.lgpl21Plus;
-    mainProgram = "dialog";
-    maintainers = with lib.maintainers; [ AndersonTorres spacefrogg ];
-    inherit (ncurses.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4af87459a2b..4cf1109ee458 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5044,8 +5044,6 @@ with pkgs;
 
   dialect = callPackage ../applications/misc/dialect { };
 
-  dialog = callPackage ../tools/misc/dialog { };
-
   dialogbox = libsForQt5.callPackage ../tools/misc/dialogbox { };
 
   dibbler = callPackage ../tools/networking/dibbler { };
