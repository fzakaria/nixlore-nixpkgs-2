From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bzip2: 1.0.6.0.1 -> 1.0.8
Date: Sat, 08 Aug 2020 21:38:29 +0000
Message-ID: <94969.patch.2b6f9909fb35@nixpkgs.nixlore.dev>
In-Reply-To: <94969@nixpkgs.nixlore.dev>
References: <94969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94969/commits/2b6f9909fb351b60798dac1fdc8558de03ce2e6a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/bzip2/default.nix | 48 +++++++++++-------------
 1 file changed, 22 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 3e20258cbbee..51d2d47c9116 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -1,6 +1,5 @@
-{ stdenv, fetchurl
+{ stdenv, lib, fetchurl
 , linkStatic ? (stdenv.hostPlatform.system == "i686-cygwin")
-, autoreconfHook
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -10,37 +9,34 @@
 
 stdenv.mkDerivation rec {
   pname = "bzip2";
-  version = "1.0.6.0.1";
+  version = "1.0.8";
 
-  /* We use versions patched to use autotools style properly,
-      saving lots of trouble. */
   src = fetchurl {
-    urls = map
-      (prefix: prefix + "/people/sbrabec/bzip2/tarballs/${pname}-${version}.tar.gz")
-      [
-        "http://ftp.uni-kl.de/pub/linux/suse"
-        "ftp://ftp.hs.uni-hamburg.de/pub/mirrors/suse"
-        "ftp://ftp.mplayerhq.hu/pub/linux/suse"
-        "http://ftp.suse.com/pub" # the original patched version but slow
-      ];
-    sha256 = "0b5b5p8c7bslc6fslcr1nj9136412v3qcvbg6yxi9argq9g72v8c";
+    url = "https://sourceware.org/pub/bzip2/${pname}-${version}.tar.gz";
+    sha256 = "0s92986cv0p692icqlw1j42y9nld8zd83qwhzbqd61p1dqbh6nmb";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  outputs = [ "bin" "dev" "out" "man" ] ++ lib.optionals linkStatic [ "static" ];
 
-  patches = [
-    ./CVE-2016-3189.patch
-    ./cve-2019-12900.patch
-  ];
-
-  postPatch = ''
-    sed -i -e '/<sys\\stat\.h>/s|\\|/|' bzip2.c
+  buildPhase = ''
+    cc=${cc:-$CC}
+    make CC=cc
+    make CC=cc -f Makefile-libbz2_so
   '';
 
-  outputs = [ "bin" "dev" "out" "man" ];
-
-  configureFlags =
-    stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    moveToOutput bin $bin
+    ln -s libbz2.so.1.0 libbz2.so.1
+    ln -s libbz2.so.1   libbz2.so
+    mv libbz2.so* $out/lib
+  '' + (if linkStatic  then ''
+    mkdir -p $static/lib
+    mv $out/lib/libz2.a $static/lib/libz2.a
+  '' else ''
+    rm $out/lib/libbz2.a
+  '');
 
   enableParallelBuilding = true;
 
