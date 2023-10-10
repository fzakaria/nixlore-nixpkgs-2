From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] minimal-bootstrap.binutils-static: init at 2.41
Date: Tue, 10 Oct 2023 11:12:06 +0000
Message-ID: <260193.patch.c2028971e6b5@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/c2028971e6b5ff26837eded7dcb7cf2a7bec7372
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/binutils/common.nix     | 10 ++
 .../minimal-bootstrap/binutils/default.nix    | 11 +--
 .../minimal-bootstrap/binutils/static.nix     | 97 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 4 files changed, 116 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
new file mode 100644
index 000000000000..20d695ab9c72
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/common.nix
@@ -0,0 +1,10 @@
+{ lib }:
+{
+  meta = with lib; {
+    description = "Tools for manipulating binaries (linker, assembler, etc.)";
+    homepage = "https://www.gnu.org/software/binutils";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
index 71e391efb550..e50b10417e6e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
@@ -17,6 +17,7 @@
 
 let
   # Based on https://github.com/ZilchOS/bootstrap-from-tcc/blob/2e0c68c36b3437386f786d619bc9a16177f2e149/using-nix/2a1-static-binutils.nix
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "binutils";
   version = "2.41";
 
@@ -51,7 +52,7 @@ let
   ];
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -70,14 +71,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/ld --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "Tools for manipulating binaries (linker, assembler, etc.)";
-    homepage = "https://www.gnu.org/software/binutils";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   cp ${src} binutils.tar.xz
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
new file mode 100644
index 000000000000..61a288c21d73
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -0,0 +1,97 @@
+{ lib
+, buildPlatform
+, hostPlatform
+, fetchurl
+, bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnupatch
+, gnused
+, gnugrep
+, gawk
+, diffutils
+, findutils
+, gnutar
+, xz
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "binutils-static";
+  version = "2.41";
+
+  src = fetchurl {
+    url = "mirror://gnu/binutils/binutils-${version}.tar.xz";
+    hash = "sha256-rppXieI0WeWWBuZxRyPy0//DHAMXQZHvDQFb3wYAdFA=";
+  };
+
+  patches = [
+    # Make binutils output deterministic by default.
+    ./deterministic.patch
+  ];
+
+  configureFlags = [
+    "CC=musl-gcc"
+    "LDFLAGS=--static"
+    "--prefix=${placeholder "out"}"
+    "--build=${buildPlatform.config}"
+    "--host=${hostPlatform.config}"
+
+    "--with-sysroot=/"
+    "--enable-deterministic-archives"
+    # depends on bison
+    "--disable-gprofng"
+
+    # Turn on --enable-new-dtags by default to make the linker set
+    # RUNPATH instead of RPATH on binaries.  This is important because
+    # RUNPATH can be overridden using LD_LIBRARY_PATH at runtime.
+    "--enable-new-dtags"
+
+    # By default binutils searches $libdir for libraries. This brings in
+    # libbfd and libopcodes into a default visibility. Drop default lib
+    # path to force users to declare their use of these libraries.
+    "--with-lib-path=:"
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
+    gnupatch
+    gnused
+    gnugrep
+    gawk
+    diffutils
+    findutils
+    gnutar
+    xz
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/ld --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xf ${src}
+  cd binutils-${version}
+
+  # Patch
+  ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
+
+  # Configure
+  bash ./configure ${lib.concatStringsSep " " configureFlags}
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  # strip to remove build dependency store path references
+  make -j $NIX_BUILD_CORES install-strip
+''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index ba19e7e723b1..e357d5e29877 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -30,6 +30,12 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    binutils-static = callPackage ./binutils/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     bzip2 = callPackage ./bzip2 {
       bash = bash_2_05;
       tinycc = tinycc-musl;
@@ -215,6 +221,7 @@ lib.makeScope
       echo ${bash.tests.get-version}
       echo ${bash_2_05.tests.get-version}
       echo ${binutils.tests.get-version}
+      echo ${binutils-static.tests.get-version}
       echo ${bzip2.tests.get-version}
       echo ${coreutils-musl.tests.get-version}
       echo ${coreutils-static.tests.get-version}
