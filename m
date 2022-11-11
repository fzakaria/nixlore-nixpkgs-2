From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `samba` cross-compilation fails
Date: Fri, 11 Nov 2022 15:06:39 +0000
Message-ID: <200638.c1311800388@nixpkgs.nixlore.dev>
In-Reply-To: <200638@nixpkgs.nixlore.dev>
References: <200638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200638#issuecomment-1311800388
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried switching back to using `wafHook`, but that still fails to build:
```diff
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , buildPackages
 , fetchurl
+, wafHook
 , pkg-config
 , bison
 , flex
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     python3Packages.python
+    wafHook
     pkg-config
     bison
     flex
@@ -106,6 +108,8 @@ stdenv.mkDerivation rec {
     ++ optional enableAcl acl
     ++ optional enablePam pam;
 
+  wafPath = "buildtools/bin/waf";
+
   postPatch = ''
     # Removes absolute paths in scripts
     sed -i 's,/sbin/,,g' ctdb/config/functions
@@ -118,9 +122,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export PKGCONFIG="$PKG_CONFIG"
+    export PYTHONHASHSEED=1
   '';
 
-  configureFlags = [
+  wafConfigureFlags = [
     "--with-static-modules=NONE"
     "--with-shared-modules=ALL"
     "--enable-fhs"
```

```
/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

/build/samba-4.15.2/bin/compile_et: line 1: ELF��M@�C@8: not found
/build/samba-4.15.2/bin/compile_et: line 2: syntax error: unexpected ")"

Waf: Leaving directory `/build/samba-4.15.2/bin/default'
Build failed
 -> task in 'HEIMDAL_HDB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMNTLM_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_GKRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K524_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HEIM_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_ASN1_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'WIND_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HX509_ERR_ET' failed with exit status 1 (run with -v to display more information)
```
