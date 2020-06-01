From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: increase the page size alignment on Aarch64 to support 64K pages
Date: Mon, 01 Jun 2020 16:22:13 +0000
Message-ID: <89317.patch.5b6e0d3deb6a@nixpkgs.nixlore.dev>
In-Reply-To: <89317@nixpkgs.nixlore.dev>
References: <89317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89317/commits/5b6e0d3deb6a41ecf5fec26d3ff4921eca053f54
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/default.nix  | 11 ++++++++++-
 pkgs/development/tools/misc/patchelf/unstable.nix | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index ad09cdc6eb33..a90229de14d7 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, lib }:
 
 stdenv.mkDerivation rec {
   name = "patchelf-0.9";
@@ -8,6 +8,15 @@ stdenv.mkDerivation rec {
     sha256 = "a0f65c1ba148890e9f2f7823f4bedf7ecad5417772f64f994004f59a39014f83";
   };
 
+  # Aarch64 supports page sizes up to 64K. GCC, binutils, etc. generate ELF
+  # files with segments aligned to 64K so that the generated binaries can run
+  # on systems with any page size configuration. However, patchelf defaults to
+  # "whatever the builder's kernel is using", which is currently 4K.
+  #
+  # Match the default from the rest of the toolchain ecosystem to support
+  # kernels with larger page sizes.
+  configureFlags = lib.optional stdenv.isAarch64 "--with-page-size=65536";
+
   setupHook = [ ./setup-hook.sh ];
 
   doCheck = false; # fails 8 out of 24 tests, problems when loading libc.so.6
diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 05d39ed56534..e8b8e5491695 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoreconfHook }:
+{ stdenv, fetchurl, autoreconfHook, lib }:
 
 stdenv.mkDerivation rec {
   name = "patchelf-${version}";
@@ -15,6 +15,15 @@ stdenv.mkDerivation rec {
       --replace "set-rpath-library.sh" ""
   '';
 
+  # Aarch64 supports page sizes up to 64K. GCC, binutils, etc. generate ELF
+  # files with segments aligned to 64K so that the generated binaries can run
+  # on systems with any page size configuration. However, patchelf defaults to
+  # "whatever the builder's kernel is using", which is currently 4K.
+  #
+  # Match the default from the rest of the toolchain ecosystem to support
+  # kernels with larger page sizes.
+  configureFlags = lib.optional stdenv.isAarch64 "--with-page-size=65536";
+
   setupHook = [ ./setup-hook.sh ];
 
   nativeBuildInputs = [ autoreconfHook ];
