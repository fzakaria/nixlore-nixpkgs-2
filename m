From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] minimal-bootstrap.bash-static: init at 5.2.15
Date: Tue, 10 Oct 2023 11:12:24 +0000
Message-ID: <260193.patch.20be577f746a@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/20be577f746af11d4650d9c0b2a5fe37aea3ca37
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bash/2.nix        | 11 +--
 .../linux/minimal-bootstrap/bash/common.nix   | 10 +++
 .../linux/minimal-bootstrap/bash/default.nix  | 11 +--
 .../linux/minimal-bootstrap/bash/static.nix   | 71 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 5 files changed, 92 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 41e3547a7861..108c26d18885 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -10,6 +10,7 @@
 , bash_2_05
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "bash";
   version = "2.05b";
 
@@ -67,7 +68,7 @@ let
   ];
 in
 kaem.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     tinycc.compiler
@@ -103,14 +104,6 @@ kaem.runCommand "${pname}-${version}" {
       ${result}/bin/bash --version
       mkdir ''${out}
     '';
-
-  meta = with lib; {
-    description = "GNU Bourne-Again Shell, the de facto standard shell on Linux";
-    homepage = "https://www.gnu.org/software/bash";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   ungz --file ${src} --output bash.tar
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
new file mode 100644
index 000000000000..c9c1f3208494
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix
@@ -0,0 +1,10 @@
+{ lib }:
+{
+  meta = with lib; {
+    description = "GNU Bourne-Again Shell, the de facto standard shell on Linux";
+    homepage = "https://www.gnu.org/software/bash";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index 35c4da7acf93..af91ee55e12d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -17,6 +17,7 @@
 , coreutils
 }:
 let
+  inherit (import ./common.nix { inherit lib; }) meta;
   pname = "bash";
   version = "5.2.15";
 
@@ -31,7 +32,7 @@ let
   ];
 in
 bootBash.runCommand "${pname}-${version}" {
-  inherit pname version;
+  inherit pname version meta;
 
   nativeBuildInputs = [
     coreutils
@@ -71,14 +72,6 @@ bootBash.runCommand "${pname}-${version}" {
       ${result}/bin/bash --version
       mkdir $out
     '';
-
-  meta = with lib; {
-    description = "GNU Bourne-Again Shell, the de facto standard shell on Linux";
-    homepage = "https://www.gnu.org/software/bash";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.unix;
-  };
 } ''
   # Unpack
   tar xzf ${src}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
new file mode 100644
index 000000000000..f08ef7da0257
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/static.nix
@@ -0,0 +1,71 @@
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
+  pname = "bash-static";
+  version = "5.2.15";
+
+  src = fetchurl {
+    url = "mirror://gnu/bash/bash-${version}.tar.gz";
+    sha256 = "132qng0jy600mv1fs95ylnlisx2wavkkgpb19c6kmz7lnmjhjwhk";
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
+    gnutar
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/bash --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xf ${src}
+  cd bash-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    --without-bash-malloc \
+    --enable-static-link \
+    bash_cv_func_strtoimax=y \
+    CC=musl-gcc
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install-strip
+  rm $out/bin/bashbug
+''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 9c1bf41df3a9..63e4ecdcc5b8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -23,6 +23,12 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    bash-static = callPackage ./bash/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     binutils = callPackage ./binutils {
       bash = bash_2_05;
       tinycc = tinycc-musl;
@@ -320,6 +326,7 @@ lib.makeScope
 
     test = kaem.runCommand "minimal-bootstrap-test" {} ''
       echo ${bash.tests.get-version}
+      echo ${bash-static.tests.get-version}
       echo ${bash_2_05.tests.get-version}
       echo ${binutils.tests.get-version}
       echo ${binutils-static.tests.get-version}
