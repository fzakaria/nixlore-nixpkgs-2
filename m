From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] minimal-bootstrap.gnumake-static: init at 4.4.1
Date: Tue, 10 Oct 2023 11:12:19 +0000
Message-ID: <260193.patch.13aa8a3a1709@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/13aa8a3a1709a1e0f1bc28f4d72d01532026be49
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  8 ++
 .../minimal-bootstrap/gnumake/common.nix      | 11 +++
 .../minimal-bootstrap/gnumake/default.nix     | 12 +--
 .../linux/minimal-bootstrap/gnumake/musl.nix  | 12 +--
 .../minimal-bootstrap/gnumake/static.nix      | 82 +++++++++++++++++++
 5 files changed, 105 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnumake/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 37ca931f8643..db1cb57d7613 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -179,6 +179,12 @@ lib.makeScope
       gnumakeBoot = gnumake;
     };
 
+    gnumake-static = callPackage ./gnumake/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
 
     gnused = callPackage ./gnused {
@@ -313,6 +319,8 @@ lib.makeScope
       echo ${gnugrep.tests.get-version}
       echo ${gnugrep-static.tests.get-version}
       echo ${gnum4.tests.get-version}
+      echo ${gnumake-musl.tests.get-version}
+      echo ${gnumake-static.tests.get-version}
       echo ${gnused.tests.get-version}
       echo ${gnused-mes.tests.get-version}
       echo ${gnused-static.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/common.nix
new file mode 100644
index 000000000000..e8f86faacda5
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/common.nix
@@ -0,0 +1,11 @@
+{ lib }:
+{
+  meta = with lib; {
+    description = "A tool to control the generation of non-source files from sources";
+    homepage = "https://www.gnu.org/software/make";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    mainProgram = "make";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
index 823d314f2802..30a55fcb2f80 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
@@ -5,6 +5,7 @@
 , gnupatch
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnumake";
   version = "4.4.1";
 
@@ -146,18 +147,9 @@ let
   objects = map (x: lib.replaceStrings [".c"] [".o"] (builtins.baseNameOf x)) sources;
 in
 kaem.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [ tinycc.compiler gnupatch ];
-
-  meta = with lib; {
-    description = "A tool to control the generation of non-source files from sources";
-    homepage = "https://www.gnu.org/software/make";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    mainProgram = "make";
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   ungz --file ${src} --output make.tar
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
index 504095732e8c..03f4a9ff5e87 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/musl.nix
@@ -13,6 +13,7 @@
 , gzip
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "gnumake-musl";
   version = "4.4.1";
 
@@ -31,7 +32,7 @@ let
   ];
 in
 bash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -49,15 +50,6 @@ bash.runCommand "${pname}-${version}" {
       ${result}/bin/make --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "A tool to control the generation of non-source files from sources";
-    homepage = "https://www.gnu.org/software/make";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    mainProgram = "make";
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   tar xzf ${src}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
new file mode 100644
index 000000000000..f5f94c999d11
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/static.nix
@@ -0,0 +1,82 @@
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
+, gzip
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "gnumake-static";
+  version = "4.4.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/make/make-${version}.tar.gz";
+    hash = "sha256-3Rb7HWe/q3mnL16DkHNcSePo5wtJRaFasfgd23hlj7M=";
+  };
+
+  patches = [
+    # Replaces /bin/sh with sh, see patch file for reasoning
+    ./0001-No-impure-bin-sh.patch
+    # Purity: don't look for library dependencies (of the form `-lfoo') in /lib
+    # and /usr/lib. It's a stupid feature anyway. Likewise, when searching for
+    # included Makefiles, don't look in /usr/include and friends.
+    ./0002-remove-impure-dirs.patch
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
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/make --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xf ${src}
+  cd make-${version}
+
+  # Patch
+  ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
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
