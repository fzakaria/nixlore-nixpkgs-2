From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] minimal-bootstrap.coreutils-static: init at 9.4
Date: Tue, 10 Oct 2023 11:12:04 +0000
Message-ID: <260193.patch.63bbc321564c@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/63bbc321564c1df209d5ea465182aa8e773593ae
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/coreutils/common.nix    | 10 +++
 .../minimal-bootstrap/coreutils/default.nix   | 11 +--
 .../minimal-bootstrap/coreutils/musl.nix      | 11 +--
 .../minimal-bootstrap/coreutils/static.nix    | 74 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 5 files changed, 94 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/coreutils/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/common.nix
new file mode 100644
index 000000000000..78698eead1c6
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/common.nix
@@ -0,0 +1,10 @@
+{ lib }:
+{
+  meta = with lib; {
+    description = "The GNU Core Utilities";
+    homepage = "https://www.gnu.org/software/coreutils";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
index 9d7480d239f2..a0a2cdc90a5d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
@@ -6,6 +6,7 @@
 , gnupatch
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "bootstrap-coreutils";
   version = "5.0";
 
@@ -71,21 +72,13 @@ let
   ];
 in
 kaem.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
     gnumake
     gnupatch
   ];
-
-  meta = with lib; {
-    description = "The GNU Core Utilities";
-    homepage = "https://www.gnu.org/software/coreutils";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   ungz --file ${src} --output coreutils.tar
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
index 14584e0a7e6d..244e04ab9a8d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/musl.nix
@@ -12,6 +12,7 @@
 , gzip
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "bootstrap-coreutils-musl";
   version = "9.4";
 
@@ -31,7 +32,7 @@ let
   ];
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -48,14 +49,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/cat --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "The GNU Core Utilities";
-    homepage = "https://www.gnu.org/software/coreutils";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   tar xzf ${src}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
new file mode 100644
index 000000000000..dd79f2030b79
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/static.nix
@@ -0,0 +1,74 @@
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
+, gnutar
+, gzip
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "coreutils-static";
+  version = "9.4";
+
+  src = fetchurl {
+    url = "mirror://gnu/coreutils/coreutils-${version}.tar.gz";
+    hash = "sha256-X2ANkJOXOwr+JTk9m8GMRPIjJlf0yg2V6jHHAutmtzk=";
+  };
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--build=${buildPlatform.config}"
+    "--host=${hostPlatform.config}"
+    # libstdbuf.so fails in static builds
+    "--enable-no-install-program=stdbuf"
+    "--enable-single-binary=symlinks"
+    "CC=musl-gcc"
+    "CFLAGS=-static"
+  ];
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
+    gnutar
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/coreutils --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xzf ${src}
+  cd coreutils-${version}
+
+  # Configure
+  bash ./configure ${lib.concatStringsSep " " configureFlags}
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 11b7f5b11a6f..d07263128cb8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -44,6 +44,11 @@ lib.makeScope
       gnumake = gnumake-musl;
       gnutar = gnutar-musl;
     };
+    coreutils-static = callPackage ./coreutils/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
 
     diffutils = callPackage ./diffutils {
       bash = bash_2_05;
@@ -206,6 +211,7 @@ lib.makeScope
       echo ${binutils.tests.get-version}
       echo ${bzip2.tests.get-version}
       echo ${coreutils-musl.tests.get-version}
+      echo ${coreutils-static.tests.get-version}
       echo ${diffutils.tests.get-version}
       echo ${findutils.tests.get-version}
       echo ${gawk-mes.tests.get-version}
