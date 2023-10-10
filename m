From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] minimal-bootstrap.gzip-static: init at 1.13
Date: Tue, 10 Oct 2023 11:12:21 +0000
Message-ID: <260193.patch.406d9f805d12@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/406d9f805d12df066e540d3d5d88d479a52b6626
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../linux/minimal-bootstrap/gzip/static.nix   | 75 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 8f57d77d4eb9..fee7a8076cf9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -239,6 +239,12 @@ lib.makeScope
       gnused = gnused-mes;
     };
 
+    gzip-static = callPackage ./gzip/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     heirloom = callPackage ./heirloom {
       bash = bash_2_05;
       tinycc = tinycc-mes;
@@ -336,6 +342,7 @@ lib.makeScope
       echo ${gnutar-musl.tests.get-version}
       echo ${gnutar-static.tests.get-version}
       echo ${gzip.tests.get-version}
+      echo ${gzip-static.tests.get-version}
       echo ${heirloom.tests.get-version}
       echo ${mes.compiler.tests.get-version}
       echo ${musl.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
new file mode 100644
index 000000000000..df562f629d5b
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
@@ -0,0 +1,75 @@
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
+  pname = "gzip-static";
+  version = "1.13";
+
+  src = fetchurl {
+    url = "mirror://gnu/gzip/gzip-${version}.tar.xz";
+    hash = "sha256-dFTraTXbF8ZlVXbC4bD6vv04tNCTbg+H9IzQYs6RoFc=";
+  };
+in
+bash.runCommand "${pname}-${version}" {
+  inherit pname version;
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
+      ${result}/bin/gzip --version
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "GNU zip compression program";
+    homepage = "https://www.gnu.org/software/gzip";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd gzip-${version}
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
+  make -j $NIX_BUILD_CORES bin_SCRIPTS=
+
+  # Install
+  make -j $NIX_BUILD_CORES bin_SCRIPTS= install
+''
