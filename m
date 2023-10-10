From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] minimal-bootstrap.gnused-static: init at 4.9
Date: Tue, 10 Oct 2023 11:12:16 +0000
Message-ID: <260193.patch.8e438b970452@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/8e438b97045294eb9a4256c7d8aeed73ad47d001
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 .../linux/minimal-bootstrap/gnused/static.nix | 68 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d7f5fd3704ee..30a2a7064cbe 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -178,6 +178,11 @@ lib.makeScope
       bash = bash_2_05;
       tinycc = tinycc-mes;
     };
+    gnused-static = callPackage ./gnused/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
 
     gnutar = callPackage ./gnutar/mes.nix {
       bash = bash_2_05;
@@ -296,6 +301,7 @@ lib.makeScope
       echo ${gnum4.tests.get-version}
       echo ${gnused.tests.get-version}
       echo ${gnused-mes.tests.get-version}
+      echo ${gnused-static.tests.get-version}
       echo ${gnutar.tests.get-version}
       echo ${gnutar-latest.tests.get-version}
       echo ${gnutar-musl.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
new file mode 100644
index 000000000000..8beb4c41277d
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnused/static.nix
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
+, gnutar
+, xz
+}:
+let
+  inherit (import ./common.nix { inherit lib; }) meta;
+  pname = "gnused-static";
+  version = "4.9";
+
+  src = fetchurl {
+    url = "mirror://gnu/sed/sed-${version}.tar.xz";
+    hash = "sha256-biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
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
+    xz
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/sed --version
+      mkdir $out
+    '';
+} ''
+  # Unpack
+  tar xf ${src}
+  cd sed-${version}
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
