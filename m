From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal (cross-compilation)
Date: Sat, 07 Oct 2023 00:38:46 +0000
Message-ID: <259461.c1751530164@nixpkgs.nixlore.dev>
In-Reply-To: <259461@nixpkgs.nixlore.dev>
References: <259461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259461#issuecomment-1751530164
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this patch:
```diff
diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
index e4a61a3c0731..6ede50b71eab 100644
--- a/pkgs/development/libraries/kerberos/heimdal.nix
+++ b/pkgs/development/libraries/kerberos/heimdal.nix
@@ -1,7 +1,8 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, python3, perl, bison, flex
 , texinfo, perlPackages
-, openldap, libcap_ng, sqlite, openssl, db, libedit, pam
+, openldap, libcap_ng, sqlite, openssl, db, libedit, pam, libxcrypt
 , CoreFoundation, Security, SystemConfiguration
+, buildPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config python3 perl bison flex texinfo ]
     ++ (with perlPackages; [ JSON ]);
   buildInputs = lib.optionals (stdenv.isLinux) [ libcap_ng ]
-    ++ [ db sqlite openssl libedit openldap pam]
+    ++ [ db sqlite openssl libedit openldap pam libxcrypt ]
     ++ lib.optionals (stdenv.isDarwin) [ CoreFoundation Security SystemConfiguration ];
 
   ## ugly, X should be made an option
@@ -43,6 +44,8 @@ stdenv.mkDerivation rec {
     "--with-openldap=${openldap.dev}"
   ] ++ lib.optionals (stdenv.isLinux) [
     "--with-capng"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "--with-cross-tools=${buildPackages.heimdal.dev}/bin"
   ];
 
   postUnpack = ''
@@ -81,8 +84,9 @@ stdenv.mkDerivation rec {
     mv $out/libexec/heimdal/heimdal/* $dev/bin
     rmdir $out/libexec/heimdal/heimdal
 
-    # compile_et is needed for cross-compiling this package and samba
+    # compile_et and slc needed for cross-compiling this package and samba
     mv lib/com_err/.libs/compile_et $dev/bin
+    mv lib/sl/.libs/slc $dev/bin
   '';
 
   # Issues with hydra
```
but then ran into https://github.com/heimdal/heimdal/issues/106:
```
/nix/store/iipxk03rab2vagl196i084b4918a65pn-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: ./.libs/libkrb5.so: undefined reference to `rk_getpwnam_r'
collect2: error: ld returned 1 exit status
```
