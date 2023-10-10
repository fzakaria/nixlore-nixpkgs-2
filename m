From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] minimal-bootstrap.linux-headers: 4.14.67 -> 6.5.6, build from source
Date: Tue, 10 Oct 2023 11:12:11 +0000
Message-ID: <260193.patch.2d2465e2399f@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/2d2465e2399fbaf3d278b14fe3df65ab9713e71b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++-
 .../linux-headers/default.nix                 | 49 ++++++++++++-------
 2 files changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c19ee163ded4..78073a62ef3d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -191,7 +191,11 @@ lib.makeScope
 
     heirloom-devtools = callPackage ./heirloom-devtools { tinycc = tinycc-mes; };
 
-    linux-headers = callPackage ./linux-headers { bash = bash_2_05; };
+    linux-headers = callPackage ./linux-headers {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
 
     ln-boot = callPackage ./ln-boot { };
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
index 6addd11554d0..485f9c3293f8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/linux-headers/default.nix
@@ -1,32 +1,40 @@
 { lib
 , fetchurl
 , bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnused
+, gnugrep
+, gawk
+, diffutils
+, findutils
 , gnutar
 , xz
 }:
 let
-  # WARNING: You probably don't want to use this package outside minimal-bootstrap
-  #
-  # We need some set of Linux kernel headers to build our bootstrap packages
-  # (gcc/binutils/glibc etc.) against. As long as it compiles it is "good enough".
-  # Therefore the requirement for correctness, completeness, platform-specific
-  # features, and being up-to-date, are very loose.
-  #
-  # Rebuilding the Linux headers from source correctly is something we can defer
-  # till we have access to gcc/binutils/perl. For now we can use Guix's assembled
-  # kernel header distribution and assume it's good enough.
   pname = "linux-headers";
-  version = "4.14.67";
+  version = "6.5.6";
 
   src = fetchurl {
-    url = "mirror://gnu/gnu/guix/bootstrap/i686-linux/20190815/linux-libre-headers-stripped-4.14.67-i686-linux.tar.xz";
-    sha256 = "0sm2z9x4wk45bh6qfs94p0w1d6hsy6dqx9sw38qsqbvxwa1qzk8s";
+    url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
+    hash = "sha256-eONtQhRUcFHCTfIUD0zglCjWxRWtmnGziyjoCUqV0vY=";
   };
 in
 bash.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [
+    gcc
+    musl
+    binutils
+    gnumake
+    gnused
+    gnugrep
+    gawk
+    diffutils
+    findutils
     gnutar
     xz
   ];
@@ -35,15 +43,18 @@ bash.runCommand "${pname}-${version}" {
     description = "Header files and scripts for Linux kernel";
     license = licenses.gpl2;
     maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.linux;
+    platforms = [ "i686-linux" ];
   };
 } ''
   # Unpack
-  cp ${src} linux-headers.tar.xz
-  unxz linux-headers.tar.xz
-  tar xf linux-headers.tar
+  tar xf ${src}
+  cd linux-${version}
+
+  # Build
+  make -j $NIX_BUILD_CORES CC=musl-gcc HOSTCC=musl-gcc ARCH=x86 headers
 
   # Install
-  mkdir $out
-  cp -r include $out
+  find usr/include -name '.*' -exec rm {} +
+  mkdir -p $out
+  cp -rv usr/include $out/
 ''
