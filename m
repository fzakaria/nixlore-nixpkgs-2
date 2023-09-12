From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] Add bsd iconv and supporting libraries
Date: Tue, 12 Sep 2023 18:29:22 +0000
Message-ID: <254801.patch.56564217d5c7@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/56564217d5c7bcce0f23114ba5ab1a32b6808941
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix               |  4 ++++
 pkgs/os-specific/bsd/freebsd/iconv.nix                 |  5 +++++
 pkgs/os-specific/bsd/freebsd/libcapsicum.nix           |  4 ++++
 pkgs/os-specific/bsd/freebsd/libcasper.nix             | 10 ++++++++++
 pkgs/os-specific/bsd/freebsd/libnv.nix                 |  7 +++++++
 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix |  4 ++++
 pkgs/stdenv/freebsd/default.nix                        |  4 ++--
 pkgs/top-level/all-packages.nix                        |  2 ++
 8 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/iconv.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libcapsicum.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libcasper.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libnv.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 83ad8b36ed0f..9d1ef984ea5b 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -61,4 +61,8 @@ lib.makeScope newScope (self: with self; {
   libkvm = callPackage ./libkvm.nix {};
   libdl = callPackage ./libdl.nix {};
   libelf = callPackage ./libelf.nix {};
+  iconv = callPackage ./iconv.nix {};
+  libcapsicum = callPackage ./libcapsicum.nix {};
+  libcasper = callPackage ./libcasper.nix {};
+  libnv = callPackage ./libnv.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/iconv.nix b/pkgs/os-specific/bsd/freebsd/iconv.nix
new file mode 100644
index 000000000000..0ee4c952eb89
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/iconv.nix
@@ -0,0 +1,5 @@
+{ mkDerivation, libc, libcapsicum, libcasper, ...}:
+mkDerivation {
+  path = "usr.bin/iconv";
+  buildInputs = [libc libcapsicum libcasper];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libcapsicum.nix b/pkgs/os-specific/bsd/freebsd/libcapsicum.nix
new file mode 100644
index 000000000000..a1b7e5f76054
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libcapsicum.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libcapsicum";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libcasper.nix b/pkgs/os-specific/bsd/freebsd/libcasper.nix
new file mode 100644
index 000000000000..79dd1d607bc2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libcasper.nix
@@ -0,0 +1,10 @@
+{ lib, stdenv, mkDerivation, libc, libnv, ...}:
+mkDerivation {
+  path = "lib/libcasper/libcasper";
+  buildInputs = [libc libnv];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "CFLAGS=-DWITH_CASPER"
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libnv.nix b/pkgs/os-specific/bsd/freebsd/libnv.nix
new file mode 100644
index 000000000000..b05ef3a0cc91
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libnv.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, libc, ...}:
+mkDerivation {
+  path = "lib/libnv";
+  extraPaths = ["sys/contrib/libnv" "sys/sys"];
+  buildInputs = [libc];
+  MK_TESTS = "no";
+}
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index 7ba687c9b7ae..3a0ed538a652 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -11,6 +11,7 @@ in
     static.patchelf
   ] ++ (with pkgs; [
     # dynamic programs
+    iconv
     bash
     patch
     diffutils
@@ -32,6 +33,9 @@ in
     freebsd.libc
     freebsd.libkvm
     freebsd.libdl
+    freebsd.libcasper
+    freebsd.libnv
+    freebsd.libcapsicum
     #freebsd.libcxx
     #freebsd.libcxxrt
     libcxxrt
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index f05857bc07e3..0ee960c7143b 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -27,8 +27,8 @@ let inherit (localSystem) system;
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/g4vqf2876zwwhkbny3qm59vc00679bk3-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-S3ch3LEVNqmQoXFzoQbzAqvULhZ90YwWcE6S5AaAHBc=";
+        url = "http://192.168.1.9:8000/gwvagb1rm9wkw9zs4f1mkgw9lq51i471-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-mhHfRDgAGJA8sb1hU6VCHC1cw1Q5Wim2R/aaG8bO5tg=";
       };
     };
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb2e2b450dbf..0b4941bd17c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23216,6 +23216,8 @@ with pkgs;
       lib.getBin stdenv.cc.libc
     else if stdenv.hostPlatform.isDarwin then
       lib.getBin darwin.libiconv
+    else if stdenv.hostPlatform.isFreeBSD then
+      lib.getBin freebsd.iconv
     else
       lib.getBin libiconvReal;
 
