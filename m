From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmicrohttpd*: add patch for CVE-2023-27371
Date: Fri, 07 Apr 2023 22:51:42 +0000
Message-ID: <225237.patch.e6b75e9cd64f@nixpkgs.nixlore.dev>
In-Reply-To: <225237@nixpkgs.nixlore.dev>
References: <225237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225237/commits/e6b75e9cd64f763342c44061b55d7e618a878a4c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmicrohttpd/0.9.69.nix           |  6 +++++-
 .../libraries/libmicrohttpd/0.9.71.nix           |  6 +++++-
 .../libraries/libmicrohttpd/0.9.72.nix           |  6 +++++-
 .../libraries/libmicrohttpd/CVE-2023-27371.nix   |  6 ++++++
 .../libraries/libmicrohttpd/generic.nix          | 16 ++++++++++++++--
 5 files changed, 35 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/libmicrohttpd/CVE-2023-27371.nix

diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.69.nix b/pkgs/development/libraries/libmicrohttpd/0.9.69.nix
index 866658c224f3..b46a29412efb 100644
--- a/pkgs/development/libraries/libmicrohttpd/0.9.69.nix
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.69.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchurl }:
+{ callPackage, fetchurl, fetchpatch }:
 
 callPackage ./generic.nix ( rec {
   version = "0.9.69";
@@ -7,4 +7,8 @@ callPackage ./generic.nix ( rec {
     url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
     sha256 = "sha256-+5trFIt4dJPmN9MINYhxHmXLy3JvoCzuLNVDxd4n434=";
   };
+
+  patches = [
+    ((import ./CVE-2023-27371.nix) fetchpatch)
+  ];
 })
diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.71.nix b/pkgs/development/libraries/libmicrohttpd/0.9.71.nix
index 7e60f8c72726..4b218afd22f5 100644
--- a/pkgs/development/libraries/libmicrohttpd/0.9.71.nix
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.71.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchurl }:
+{ callPackage, fetchurl, fetchpatch }:
 
 callPackage ./generic.nix ( rec {
   version = "0.9.71";
@@ -7,4 +7,8 @@ callPackage ./generic.nix ( rec {
     url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
     sha256 = "10mii4mifmfs3v7kgciqml7f0fj7ljp0sngrx64pnwmgbzl4bx78";
   };
+
+  patches = [
+    ((import ./CVE-2023-27371.nix) fetchpatch)
+  ];
 })
diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.72.nix b/pkgs/development/libraries/libmicrohttpd/0.9.72.nix
index 4c695218184c..ba6cdff803c6 100644
--- a/pkgs/development/libraries/libmicrohttpd/0.9.72.nix
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.72.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchurl }:
+{ callPackage, fetchurl, fetchpatch }:
 
 callPackage ./generic.nix ( rec {
   version = "0.9.72";
@@ -7,4 +7,8 @@ callPackage ./generic.nix ( rec {
     url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
     sha256 = "sha256-Cugl+ODX9BIB/USg3xz0VMHLC8UP6dWcJlUiYCZML/g=";
   };
+
+  patches = [
+    ((import ./CVE-2023-27371.nix) fetchpatch)
+  ];
 })
diff --git a/pkgs/development/libraries/libmicrohttpd/CVE-2023-27371.nix b/pkgs/development/libraries/libmicrohttpd/CVE-2023-27371.nix
new file mode 100644
index 000000000000..c896a032e87d
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/CVE-2023-27371.nix
@@ -0,0 +1,6 @@
+fetchpatch: fetchpatch {
+  name = "CVE-2023-27371.patch";
+  url = "https://git.gnunet.org/libmicrohttpd.git/patch/?id=6d6846e20bfdf4b3eb1b592c97520a532f724238";
+  excludes = [ "ChangeLog" ];
+  sha256 = "sha256-t40ivMYhh6m4lXRf4ttQ7iZRz/9xkF5td2UmO/c0Zgc=";
+}
diff --git a/pkgs/development/libraries/libmicrohttpd/generic.nix b/pkgs/development/libraries/libmicrohttpd/generic.nix
index 0af066c71238..f7794d7a9b4e 100644
--- a/pkgs/development/libraries/libmicrohttpd/generic.nix
+++ b/pkgs/development/libraries/libmicrohttpd/generic.nix
@@ -1,4 +1,16 @@
-{ lib, stdenv, libgcrypt, curl, gnutls, pkg-config, libiconv, libintl, version, src, meta ? {} }:
+{ lib
+, stdenv
+, libgcrypt
+, curl
+, gnutls
+, pkg-config
+, libiconv
+, libintl
+, version
+, src
+, meta ? {}
+, patches ? []
+}:
 
 let
   meta_ = meta;
@@ -6,7 +18,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libmicrohttpd";
-  inherit version src;
+  inherit version src patches;
 
   outputs = [ "out" "dev" "devdoc" "info" ];
   nativeBuildInputs = [ pkg-config ];
