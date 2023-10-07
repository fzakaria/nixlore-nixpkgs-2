From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal (cross-compilation)
Date: Sat, 07 Oct 2023 12:15:25 +0000
Message-ID: <259461.c1751696836@nixpkgs.nixlore.dev>
In-Reply-To: <259461@nixpkgs.nixlore.dev>
References: <259461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259461#issuecomment-1751696836
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, thanks! I added one of the patches from that issue, and now it compiles.

```patch
diff --git a/pkgs/development/libraries/kerberos/heimdal-missing-rk_getpwnam_r.patch b/pkgs/development/libraries/kerberos/heimdal-missing-rk_getpwnam_r.patch
new file mode 100644
index 000000000000..27f4af7c51d7
--- /dev/null
+++ b/pkgs/development/libraries/kerberos/heimdal-missing-rk_getpwnam_r.patch
@@ -0,0 +1,10 @@
+--- a/lib/roken/version-script.map
++++ b/lib/roken/version-script.map
+@@ -73,6 +73,7 @@ HEIMDAL_ROKEN_1.0 {
+ 		rk_getipnodebyname;
+ 		rk_getnameinfo;
+ 		rk_getprogname;
++		rk_getpwnam_r;
+ 		rk_glob;
+ 		rk_globfree;
+ 		rk_hex_decode; 
diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
index e4a61a3c0731..9615b8a21ab0 100644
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
@@ -17,12 +18,15 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "man" "info" ];
 
-  patches = [ ./heimdal-make-missing-headers.patch ];
+  patches = [
+    ./heimdal-make-missing-headers.patch
+    ./heimdal-missing-rk_getpwnam_r.patch
+  ];
 
   nativeBuildInputs = [ autoreconfHook pkg-config python3 perl bison flex texinfo ]
     ++ (with perlPackages; [ JSON ]);
   buildInputs = lib.optionals (stdenv.isLinux) [ libcap_ng ]
-    ++ [ db sqlite openssl libedit openldap pam]
+    ++ [ db sqlite openssl libedit openldap pam libxcrypt ]
     ++ lib.optionals (stdenv.isDarwin) [ CoreFoundation Security SystemConfiguration ];
 
   ## ugly, X should be made an option
@@ -43,6 +47,8 @@ stdenv.mkDerivation rec {
     "--with-openldap=${openldap.dev}"
   ] ++ lib.optionals (stdenv.isLinux) [
     "--with-capng"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "--with-cross-tools=${buildPackages.heimdal.dev}/bin"
   ];
 
   postUnpack = ''
@@ -81,8 +87,9 @@ stdenv.mkDerivation rec {
     mv $out/libexec/heimdal/heimdal/* $dev/bin
     rmdir $out/libexec/heimdal/heimdal
 
-    # compile_et is needed for cross-compiling this package and samba
+    # compile_et and slc needed for cross-compiling this package and samba
     mv lib/com_err/.libs/compile_et $dev/bin
+    mv lib/sl/.libs/slc $dev/bin
   '';
 
   # Issues with hydra
```

Now to actually test whether it works correctly. Is it possible to run NixOS tests cross-compiled?
