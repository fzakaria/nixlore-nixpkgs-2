From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: Disable parallel building
Date: Fri, 24 Jun 2022 13:17:42 +0000
Message-ID: <178864.patch.4a29a4e192f6@nixpkgs.nixlore.dev>
In-Reply-To: <178864@nixpkgs.nixlore.dev>
References: <178864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178864/commits/4a29a4e192f6b776a669c05afcab15e442b57a40
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed on our 48 core machine with:

libtool: link: cc -g -O2 -o .libs/ldif-filter ldif-filter.o slapd-common.o  ../../libraries/liblutil/liblutil.a ../../libraries/libldap/.libs
/libldap.so /build/openldap-2.6.2/libraries/liblber/.libs/liblber.so ../../libraries/liblber/.libs/liblber.so /nix/store/zkw493raash35m4al6bh
rzvvwm2f0bdi-cyrus-sasl-2.1.28/lib/libsasl2.so -lssl -lcrypto -lcrypt -Wl,-rpath -Wl,/nix/store/wj7pax447418mk0h0iv7kl8ybb8z1qsd-openldap-2.6
.2/lib -Wl,-rpath -Wl,/nix/store/zkw493raash35m4al6bhrzvvwm2f0bdi-cyrus-sasl-2.1.28/lib
checking how to run the C preprocessor... gcc -E
/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find slapd-common.o: No such file or directory
...
collect2: error: ld returned 1 exit status
---
 pkgs/development/libraries/openldap/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index c57aa560fc2b..9cd19645d218 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 
-# dependencies
+  # dependencies
 , cyrus_sasl
 , db
 , groff
@@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
     "devdoc"
   ];
 
-  enableParallelBuilding = true;
+  # Fails to build with 48 cores because of ld not finding slapd-common.o
+  enableParallelBuilding = false;
 
   nativeBuildInputs = [
     groff
@@ -59,9 +60,9 @@ stdenv.mkDerivation rec {
     "ac_cv_func_memcmp_working=yes"
   ] ++ lib.optional stdenv.isFreeBSD "--with-pic";
 
-  makeFlags= [
+  makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
-    "STRIP="  # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
+    "STRIP=" # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
     "prefix=${placeholder "out"}"
     "sysconfdir=${placeholder "out"}/etc"
     "systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
@@ -116,6 +117,6 @@ stdenv.mkDerivation rec {
     description = "An open source implementation of the Lightweight Directory Access Protocol";
     license = licenses.openldap;
     maintainers = with maintainers; [ ajs124 das_j hexa ];
-    platforms   = platforms.unix;
+    platforms = platforms.unix;
   };
 }
