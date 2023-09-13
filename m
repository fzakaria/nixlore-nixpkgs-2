From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4th: refactor
Date: Wed, 13 Sep 2023 20:32:47 +0000
Message-ID: <255016.patch.88b90d86ea3c@nixpkgs.nixlore.dev>
In-Reply-To: <255016@nixpkgs.nixlore.dev>
References: <255016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255016/commits/88b90d86ea3ccd7c37e69ec6426f68fe3ba914a2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate to by-name
- Split outputs
- finalAttrs
---
 .../_4/_4th/001-install-manual-fixup.diff     | 12 +++++
 pkgs/by-name/_4/_4th/package.nix              | 52 +++++++++++++++++++
 .../4th/001-install-manual-fixup.diff         | 12 -----
 pkgs/development/compilers/4th/default.nix    | 46 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 64 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/_4/_4th/001-install-manual-fixup.diff
 create mode 100644 pkgs/by-name/_4/_4th/package.nix
 delete mode 100644 pkgs/development/compilers/4th/001-install-manual-fixup.diff
 delete mode 100644 pkgs/development/compilers/4th/default.nix

diff --git a/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff b/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff
new file mode 100644
index 000000000000..6002e7a0d99f
--- /dev/null
+++ b/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff
@@ -0,0 +1,12 @@
+diff -Naur 4th-3.64.0-old/sources/Makefile 4th-3.64.0-new/sources/Makefile
+--- 4th-3.64.0-old/sources/Makefile	2022-03-15 12:37:45.925122854 -0300
++++ 4th-3.64.0-new/sources/Makefile	2022-03-15 12:38:50.987870211 -0300
+@@ -125,7 +125,7 @@
+ 
+ install: mostlyinstall
+ 	install -Dm644 ../documentation/4th.1 $(MANDIR)/man1/4th.1
+-	install -Dm644 ../documentation/4tHmanual.txt $(DOCDIR)/4th/
++	install -Dm644 ../documentation/4tHmanual.pdf $(DOCDIR)/4th/
+ 
+ uninstall:
+ 	-rm -f $(LIBRARIES)/lib4th.{a,so*}
diff --git a/pkgs/by-name/_4/_4th/package.nix b/pkgs/by-name/_4/_4th/package.nix
new file mode 100644
index 000000000000..18811f5b9bf7
--- /dev/null
+++ b/pkgs/by-name/_4/_4th/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "4th";
+  version = "3.64.1";
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/forth-4th/files/4th-${finalAttrs.version}/4th-${finalAttrs.version}-unix.tar.gz";
+    hash = "sha256-+W6nTNsqrf3Dvr+NbSz3uJdrXVbBI3OHR5v/rs7en+M=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  patches = [
+    # Fix install manual; report this patch to upstream
+    ./001-install-manual-fixup.diff
+  ];
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "-C sources"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  preInstall = ''
+    install -d ${placeholder "out"}/bin \
+               ${placeholder "out"}/lib \
+               ${placeholder "out"}/share/doc/4th \
+               ${placeholder "man"}/share/man
+  '';
+
+  installFlags = [
+    "BINARIES=${placeholder "out"}/bin"
+    "LIBRARIES=${placeholder "out"}/lib"
+    "DOCDIR=${placeholder "out"}/share/doc"
+    "MANDIR=${placeholder "man"}/share/man"
+  ];
+
+  meta = {
+    homepage = "https://thebeez.home.xs4all.nl/4tH/index.html";
+    description = "A portable Forth compiler";
+    license = lib.licenses.lgpl3Plus;
+    mainProgram = "4th";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
+# TODO: set Makefile according to platform
diff --git a/pkgs/development/compilers/4th/001-install-manual-fixup.diff b/pkgs/development/compilers/4th/001-install-manual-fixup.diff
deleted file mode 100644
index 6002e7a0d99f..000000000000
--- a/pkgs/development/compilers/4th/001-install-manual-fixup.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur 4th-3.64.0-old/sources/Makefile 4th-3.64.0-new/sources/Makefile
---- 4th-3.64.0-old/sources/Makefile	2022-03-15 12:37:45.925122854 -0300
-+++ 4th-3.64.0-new/sources/Makefile	2022-03-15 12:38:50.987870211 -0300
-@@ -125,7 +125,7 @@
- 
- install: mostlyinstall
- 	install -Dm644 ../documentation/4th.1 $(MANDIR)/man1/4th.1
--	install -Dm644 ../documentation/4tHmanual.txt $(DOCDIR)/4th/
-+	install -Dm644 ../documentation/4tHmanual.pdf $(DOCDIR)/4th/
- 
- uninstall:
- 	-rm -f $(LIBRARIES)/lib4th.{a,so*}
diff --git a/pkgs/development/compilers/4th/default.nix b/pkgs/development/compilers/4th/default.nix
deleted file mode 100644
index e2fd7567f11e..000000000000
--- a/pkgs/development/compilers/4th/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "4th";
-  version = "3.64.1";
-
-  src = fetchurl {
-    url = "https://sourceforge.net/projects/forth-4th/files/${pname}-${version}/${pname}-${version}-unix.tar.gz";
-    hash = "sha256-+W6nTNsqrf3Dvr+NbSz3uJdrXVbBI3OHR5v/rs7en+M=";
-  };
-
-  patches = [
-    # Fix install manual; report this patch to upstream
-    ./001-install-manual-fixup.diff
-  ];
-
-  dontConfigure = true;
-
-  makeFlags = [
-    "-C sources"
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  preInstall = ''
-    install -d ${placeholder "out"}/bin \
-      ${placeholder "out"}/lib \
-      ${placeholder "out"}/share/doc/${pname} \
-      ${placeholder "out"}/share/man
-  '';
-
-  installFlags = [
-    "BINARIES=${placeholder "out"}/bin"
-    "LIBRARIES=${placeholder "out"}/lib"
-    "DOCDIR=${placeholder "out"}/share/doc"
-    "MANDIR=${placeholder "out"}/share/man"
-  ];
-
-  meta = with lib; {
-    homepage = "https://thebeez.home.xs4all.nl/4tH/index.html";
-    description = "A portable Forth compiler";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
-# TODO: set Makefile according to platform
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fbff2c5a7b2..f5cfa630948c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15422,8 +15422,6 @@ with pkgs;
 
   ### DEVELOPMENT / COMPILERS
 
-  _4th = callPackage ../development/compilers/4th { };
-
   temurin-bin-20 = javaPackages.compiler.temurin-bin.jdk-20;
   temurin-jre-bin-20 = javaPackages.compiler.temurin-bin.jre-20;
 
