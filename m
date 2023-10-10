From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] minimal-bootstrap.gawk-static: init at 5.2.2
Date: Tue, 10 Oct 2023 11:12:14 +0000
Message-ID: <260193.patch.76d1c9861547@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/76d1c9861547297a5ccece340c4d0882d53cc25a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       | 19 +++--
 .../linux/minimal-bootstrap/gawk/static.nix   | 69 +++++++++++++++++++
 2 files changed, 82 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index eeff5611b355..6391d8b1916e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -82,18 +82,24 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    gawk = callPackage ./gawk {
+      bash = bash_2_05;
+      tinycc = tinycc-musl;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-musl;
+      bootGawk = gawk-mes;
+    };
+
     gawk-mes = callPackage ./gawk/mes.nix {
       bash = bash_2_05;
       tinycc = tinycc-mes;
       gnused = gnused-mes;
     };
 
-    gawk = callPackage ./gawk {
-      bash = bash_2_05;
-      tinycc = tinycc-musl;
+    gawk-static = callPackage ./gawk/static.nix {
+      gcc = gcc-latest;
       gnumake = gnumake-musl;
-      gnutar = gnutar-musl;
-      bootGawk = gawk-mes;
+      gnutar = gnutar-latest;
     };
 
     gcc46 = callPackage ./gcc/4.6.nix {
@@ -269,8 +275,9 @@ lib.makeScope
       echo ${coreutils-static.tests.get-version}
       echo ${diffutils.tests.get-version}
       echo ${findutils.tests.get-version}
-      echo ${gawk-mes.tests.get-version}
       echo ${gawk.tests.get-version}
+      echo ${gawk-mes.tests.get-version}
+      echo ${gawk-static.tests.get-version}
       echo ${gcc46.tests.get-version}
       echo ${gcc46-cxx.tests.hello-world}
       echo ${gcc8.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
new file mode 100644
index 000000000000..dfd8eccb3d7f
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gawk/static.nix
@@ -0,0 +1,69 @@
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
+  pname = "gawk-static";
+  version = "5.2.2";
+
+  src = fetchurl {
+    url = "mirror://gnu/gawk/gawk-${version}.tar.gz";
+    hash = "sha256-lFrvfM/xAfILIqEIArwAXplKsrjqPnJMwaGXxi9B9lA=";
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
+      ${result}/bin/awk --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xf ${src}
+  cd gawk-${version}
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
+  rm $out/bin/gawkbug
+''
