From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] lrzip: cleanup
Date: Wed, 25 Nov 2020 03:08:34 +0000
Message-ID: <104849.patch.7bc24e464c2c@nixpkgs.nixlore.dev>
In-Reply-To: <104849@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849/commits/7bc24e464c2c49d80f7ea2fa6d4c087dc752f6ca
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/lrzip/default.nix      | 12 ++++++------
 pkgs/tools/compression/lrzip/default.upstream |  8 --------
 2 files changed, 6 insertions(+), 14 deletions(-)
 delete mode 100644 pkgs/tools/compression/lrzip/default.upstream

diff --git a/pkgs/tools/compression/lrzip/default.nix b/pkgs/tools/compression/lrzip/default.nix
index aaddb6299c4b..7b3f10fefe7f 100644
--- a/pkgs/tools/compression/lrzip/default.nix
+++ b/pkgs/tools/compression/lrzip/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, zlib, lzo, bzip2, nasm, perl}:
+{ stdenv, fetchurl, zlib, lzo, bzip2, nasm, perl }:
 
 stdenv.mkDerivation rec {
   version = "0.631";
@@ -9,13 +9,13 @@ stdenv.mkDerivation rec {
     sha256 = "0mb449vmmwpkalq732jdyginvql57nxyd31sszb108yps1lf448d";
   };
 
-  buildInputs = [ zlib lzo bzip2 nasm perl ];
+  nativeBuildInputs = [ nasm perl ];
+  buildInputs = [ zlib lzo bzip2 ];
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = "http://ck.kolivas.org/apps/lrzip/";
     description = "The CK LRZIP compression program (LZMA + RZIP)";
-    license = stdenv.lib.licenses.gpl2Plus;
-    inherit version;
-    platforms = stdenv.lib.platforms.unix;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/tools/compression/lrzip/default.upstream b/pkgs/tools/compression/lrzip/default.upstream
deleted file mode 100644
index 1b8345986374..000000000000
--- a/pkgs/tools/compression/lrzip/default.upstream
+++ /dev/null
@@ -1,8 +0,0 @@
-url http://ck.kolivas.org/apps/lrzip/
-version_link '[.]tar[.]bz2$'
-
-do_overwrite () {
-  ensure_hash
-  set_var_value version "$CURRENT_VERSION"
-  set_var_value sha256 "$CURRENT_HASH"
-}
