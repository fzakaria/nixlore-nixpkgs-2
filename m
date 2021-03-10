From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] libsmbios: fix cross-compilation with musl
Date: Wed, 10 Mar 2021 22:29:17 +0000
Message-ID: <115841.patch.3e4cd0b89973@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841/commits/3e4cd0b89973815cb2edbde0708b39f701ef9a8c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libsmbios/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/libsmbios/default.nix b/pkgs/os-specific/linux/libsmbios/default.nix
index 46d0e94bb14c..f5bf7321798f 100644
--- a/pkgs/os-specific/linux/libsmbios/default.nix
+++ b/pkgs/os-specific/linux/libsmbios/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, help2man, gettext
-, libxml2, perl, python3, doxygen }:
+, fetchpatch, libxml2, perl, python3, doxygen }:
 
 
 stdenv.mkDerivation rec {
@@ -13,11 +13,24 @@ stdenv.mkDerivation rec {
     sha256 = "0krwwydyvb9224r884y1mlmzyxhlfrcqw73vi1j8787rl0gl5a2i";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/testing/libsmbios_c/fixes.patch?id=d41429e184408e6a35f789ca19296ef37559ea47";
+      sha256 = "sha256-vMiqYyuFI5QVvgVyiz3oBYi0M6tO/D3Q3vJ+IWCCh4M=";
+    })
+  ];
+
+  strictDeps = true;
+
   nativeBuildInputs = [ autoreconfHook doxygen gettext libxml2 help2man perl pkg-config ];
 
-  buildInputs = [ python3 ];
+  buildInputs = [ python3 libxml2 ];
 
-  configureFlags = [ "--disable-graphviz" ];
+  configureFlags = [
+    "--disable-graphviz"
+    "ac_cv_func_malloc_0_nonnull=yes"
+    "ac_cv_func_realloc_0_nonnull=yes"
+  ];
 
   enableParallelBuilding = true;
 
