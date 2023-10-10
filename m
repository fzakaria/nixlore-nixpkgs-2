From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] minimal-bootstrap.bzip2-static: init at 1.0.8
Date: Tue, 10 Oct 2023 11:12:22 +0000
Message-ID: <260193.patch.f7e8182995b4@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/f7e8182995b498a331a3f1e29ab500b5949ba79d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/bzip2/static.nix  | 59 +++++++++++++++++++
 .../linux/minimal-bootstrap/default.nix       |  7 +++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix
new file mode 100644
index 000000000000..611d1f6ede3e
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/static.nix
@@ -0,0 +1,59 @@
+{ lib
+, fetchurl
+, bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnutar
+, gzip
+}:
+let
+  pname = "bzip2-static";
+  version = "1.0.8";
+
+  src = fetchurl {
+    url = "https://sourceware.org/pub/bzip2/bzip2-${version}.tar.gz";
+    sha256 = "0s92986cv0p692icqlw1j42y9nld8zd83qwhzbqd61p1dqbh6nmb";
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
+    gnutar
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/bzip2 --help
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "High-quality data compression program";
+    homepage = "https://www.sourceware.org/bzip2";
+    license = licenses.bsdOriginal;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd bzip2-${version}
+
+  # Build
+  make \
+    -j $NIX_BUILD_CORES \
+    CC=musl-gcc \
+    CFLAGS=-static \
+    bzip2 bzip2recover
+
+  # Install
+  make install -j $NIX_BUILD_CORES PREFIX=$out
+''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index fee7a8076cf9..2f03beac41f3 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -55,6 +55,12 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    bzip2-static = callPackage ./bzip2/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     coreutils = callPackage ./coreutils { tinycc = tinycc-mes; };
     coreutils-musl = callPackage ./coreutils/musl.nix {
       bash = bash_2_05;
@@ -314,6 +320,7 @@ lib.makeScope
       echo ${bison.tests.get-version}
       echo ${busybox-static.tests.get-version}
       echo ${bzip2.tests.get-version}
+      echo ${bzip2-static.tests.get-version}
       echo ${coreutils-musl.tests.get-version}
       echo ${coreutils-static.tests.get-version}
       echo ${diffutils.tests.get-version}
