From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] minimal-bootstrap.gnutar-static: init at 1.35
Date: Tue, 10 Oct 2023 11:12:05 +0000
Message-ID: <260193.patch.aa88e7d69d55@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/aa88e7d69d55effe288637d44a4a83384ac43be8
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       | 17 +++--
 .../linux/minimal-bootstrap/gnutar/common.nix | 11 +++
 .../linux/minimal-bootstrap/gnutar/latest.nix | 12 +---
 .../linux/minimal-bootstrap/gnutar/mes.nix    | 12 +---
 .../linux/minimal-bootstrap/gnutar/musl.nix   | 12 +---
 .../linux/minimal-bootstrap/gnutar/static.nix | 68 +++++++++++++++++++
 6 files changed, 97 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnutar/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d07263128cb8..ba19e7e723b1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -141,17 +141,23 @@ lib.makeScope
       gnused = gnused-mes;
     };
 
+    # FIXME: better package naming scheme
+    gnutar-latest = callPackage ./gnutar/latest.nix {
+      gcc = gcc46;
+      gnumake = gnumake-musl;
+      gnutarBoot = gnutar-musl;
+    };
+
     gnutar-musl = callPackage ./gnutar/musl.nix {
       bash = bash_2_05;
       tinycc = tinycc-musl;
       gnused = gnused-mes;
     };
 
-    # FIXME: better package naming scheme
-    gnutar-latest = callPackage ./gnutar/latest.nix {
-      gcc = gcc46;
+    gnutar-static = callPackage ./gnutar/static.nix {
+      gcc = gcc-latest;
       gnumake = gnumake-musl;
-      gnutarBoot = gnutar-musl;
+      gnutarBoot = gnutar-latest;
     };
 
     gzip = callPackage ./gzip {
@@ -224,8 +230,9 @@ lib.makeScope
       echo ${gnused.tests.get-version}
       echo ${gnused-mes.tests.get-version}
       echo ${gnutar.tests.get-version}
-      echo ${gnutar-musl.tests.get-version}
       echo ${gnutar-latest.tests.get-version}
+      echo ${gnutar-musl.tests.get-version}
+      echo ${gnutar-static.tests.get-version}
       echo ${gzip.tests.get-version}
       echo ${heirloom.tests.get-version}
       echo ${mes.compiler.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/common.nix
new file mode 100644
index 000000000000..02eb887ff90c
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/common.nix
@@ -0,0 +1,11 @@
+{ lib }:
+{
+  meta = with lib; {
+    description = "GNU implementation of the `tar' archiver";
+    homepage = "https://www.gnu.org/software/tar";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    mainProgram = "tar";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
index 717ea9868fd9..9bd0260be366 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/latest.nix
@@ -14,6 +14,7 @@
 , gnutarBoot
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnutar";
   version = "1.35";
 
@@ -23,7 +24,7 @@ let
   };
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     gcc
@@ -42,15 +43,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/tar --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "GNU implementation of the `tar' archiver";
-    homepage = "https://www.gnu.org/software/tar";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    mainProgram = "tar";
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   tar xzf ${src}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
index e07561b3e7e5..b8587d380fcf 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/mes.nix
@@ -9,6 +9,7 @@
 , gnugrep
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnutar";
   # >= 1.13 is incompatible with mes-libc
   version = "1.12";
@@ -19,7 +20,7 @@ let
   };
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -33,15 +34,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/tar --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "GNU implementation of the `tar' archiver";
-    homepage = "https://www.gnu.org/software/tar";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    mainProgram = "tar";
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   ungz --file ${src} --output tar.tar
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
index 0818a0de39a2..a117728327a0 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/musl.nix
@@ -11,6 +11,7 @@
 let
   # gnutar with musl preserves modify times, allowing make to not try
   # rebuilding pregenerated files
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnutar-musl";
   version = "1.12";
 
@@ -20,7 +21,7 @@ let
   };
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -34,15 +35,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/tar --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "GNU implementation of the `tar' archiver";
-    homepage = "https://www.gnu.org/software/tar";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    mainProgram = "tar";
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   ungz --file ${src} --output tar.tar
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix
new file mode 100644
index 000000000000..8dda6698f5eb
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnutar/static.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPlatform
+, hostPlatform
+, fetchurl
+, bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnused
+, gnugrep
+, gawk
+, diffutils
+, findutils
+, gnutarBoot
+, gzip
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "gnutar-static";
+  version = "1.35";
+
+  src = fetchurl {
+    url = "mirror://gnu/tar/tar-${version}.tar.gz";
+    hash = "sha256-FNVeMgY+qVJuBX+/Nfyr1TN452l4fv95GcN1WwLStX4=";
+  };
+in
+bash.runCommand "${pname}-${version}" {
+  inherit pname version meta;
+
+  nativeBuildInputs = [
+    gcc
+    musl
+    binutils
+    gnumake
+    gnused
+    gnugrep
+    gawk
+    diffutils
+    findutils
+    gnutarBoot
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/tar --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xzf ${src}
+  cd tar-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    CC=musl-gcc \
+    CFLAGS=-static
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
