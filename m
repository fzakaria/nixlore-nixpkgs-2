From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] minimal-bootstrap.glibc: init at 2.38
Date: Tue, 10 Oct 2023 11:12:15 +0000
Message-ID: <260193.patch.8caa36c70d03@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/8caa36c70d039bc4f2e9d6f84f7f7df93cfc6878
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  9 ++
 .../linux/minimal-bootstrap/glibc/default.nix | 96 +++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 6391d8b1916e..d7f5fd3704ee 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -133,6 +133,14 @@ lib.makeScope
       gawk = gawk-mes;
     };
 
+    glibc = callPackage ./glibc {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+      gnugrep = gnugrep-static;
+      gawk = gawk-static;
+    };
+
     gnugrep = callPackage ./gnugrep {
       bash = bash_2_05;
       tinycc = tinycc-mes;
@@ -282,6 +290,7 @@ lib.makeScope
       echo ${gcc46-cxx.tests.hello-world}
       echo ${gcc8.tests.hello-world}
       echo ${gcc-latest.tests.hello-world}
+      echo ${glibc.tests.hello-world}
       echo ${gnugrep.tests.get-version}
       echo ${gnugrep-static.tests.get-version}
       echo ${gnum4.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
new file mode 100644
index 000000000000..fae1a5e2c7fc
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -0,0 +1,96 @@
+{ lib
+, buildPlatform
+, hostPlatform
+, fetchurl
+, bash
+, gcc
+, binutils
+, linux-headers
+, gnumake
+, gnused
+, gnugrep
+, gawk
+, diffutils
+, findutils
+, python
+, bison
+, gnutar
+, xz
+}:
+let
+  pname = "glibc";
+  version = "2.38";
+
+  src = fetchurl {
+    url = "mirror://gnu/libc/glibc-${version}.tar.xz";
+    hash = "sha256-+4KZiZiyspllRnvBtp0VLpwwfSzzAcnq+0VVt3DvP9I=";
+  };
+in
+bash.runCommand "${pname}-${version}" {
+  inherit pname version;
+
+  nativeBuildInputs = [
+    gcc
+    binutils
+    gnumake
+    gnused
+    gnugrep
+    gawk
+    diffutils
+    findutils
+    python
+    bison
+    gnutar
+    xz
+  ];
+
+  passthru.tests.hello-world = result:
+    bash.runCommand "${pname}-simple-program-${version}" {
+        nativeBuildInputs = [ gcc binutils ];
+      } ''
+        cat <<EOF >> test.c
+        #include <stdio.h>
+        int main() {
+          printf("Hello World!\n");
+          return 0;
+        }
+        EOF
+        gcc \
+          -Wl,--dynamic-linker=${result}/lib/ld-linux.so.2 \
+          -B${result}/lib \
+          -I${result}/include \
+          -o test test.c
+        ./test
+        mkdir $out
+      '';
+
+  meta = with lib; {
+    description = "The GNU C Library";
+    homepage = "https://www.gnu.org/software/libc/";
+    license = licenses.lgpl2Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.linux;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd glibc-${version}
+
+  # Configure
+  mkdir build
+  cd build
+  # libstdc++.so is built against musl and fails to link
+  export CXX=false
+  bash ../configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    --with-headers=${linux-headers}/include
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES INSTALL_UNCOMPRESSED=yes install
+  find $out/{bin,sbin,lib,libexec} -type f -exec strip --strip-unneeded {} + || true
+''
