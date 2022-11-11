From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: 4.15.9 -> 4.17.2
Date: Fri, 11 Nov 2022 07:46:15 +0000
Message-ID: <200545.c1311346191@nixpkgs.nixlore.dev>
In-Reply-To: <200545@nixpkgs.nixlore.dev>
References: <200545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200545#issuecomment-1311346191
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cross, a start for fixing this is (taken from the waf hook :smile: ):
```patch
diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 27c5282fe28..63fd2514045 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -120,6 +120,9 @@ stdenv.mkDerivation rec {
     export PKGCONFIG="$PKG_CONFIG"
   '';
 
+  # ERROR: Mismatch between --build and --host. Please use --cross-compile instead
+  configurePlatforms = [ ];
+
   configureFlags = [
     "--with-static-modules=NONE"
     "--with-shared-modules=ALL"
@@ -127,6 +130,8 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
     "--disable-rpath"
+    "--cross-compile"
+    "--cross-execute=${stdenv.targetPlatform.emulator buildPackages}"
   ] ++ optional (!enableDomainController)
     "--without-ad-dc"
   ++ optionals (!enableLDAP) [
```
But it's not a full fix. Seems like compile_et is not working properly when cross-compiling.

Last part of the logs
```
[273/273] Linking bin/default/third_party/heimdal_build/compile_et
[274/289] Processing HEIMDAL_HEIM_ERR_ET: third_party/heimdal/lib/base/heim_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/base/heim_err.c bin/default/third_party/heimdal/lib/base/heim_err.h
[275/289] Processing HEIMNTLM_ET: third_party/heimdal/lib/ntlm/ntlm_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/ntlm/ntlm_err.c bin/default/third_party/heimdal/lib/ntlm/ntlm_err.h
[276/289] Processing HEIMDAL_HDB_ERR_ET: third_party/heimdal/lib/hdb/hdb_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/hdb/hdb_err.c bin/default/third_party/heimdal/lib/hdb/hdb_err.h
[277/289] Processing HEIMDAL_NEGOEX_ERR_ET: third_party/heimdal/lib/gssapi/spnego/negoex_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/gssapi/spnego/negoex_err.c bin/default/third_party/heimdal/lib/gssapi/spnego/negoex_err.h
[278/289] Processing HEIMDAL_GKRB5_ERR_ET: third_party/heimdal/lib/gssapi/krb5/gkrb5_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/gssapi/krb5/gkrb5_err.c bin/default/third_party/heimdal/lib/gssapi/krb5/gkrb5_err.h
[279/289] Processing HEIMDAL_KRB5_ERR_ET: third_party/heimdal/lib/krb5/krb5_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/krb5_err.c bin/default/third_party/heimdal/lib/krb5/krb5_err.h
[280/289] Processing HEIMDAL_KRB_ERR_ET: third_party/heimdal/lib/krb5/krb_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/krb_err.c bin/default/third_party/heimdal/lib/krb5/krb_err.h
[281/289] Processing HEIMDAL_K524_ERR_ET: third_party/heimdal/lib/krb5/k524_err.et third_party/heimdal_build/et_compile_wrapper.sh -> bin/default/third_party/heimdal/lib/krb5/k524_err.c bin/default/third_party/heimdal/lib/krb5/k524_err.h
/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

/build/samba-4.17.2/bin/compile_et: line 1: can't open : no such file
/build/samba-4.17.2/bin/compile_et: line 3: syntax error: unterminated quoted string

Waf: Leaving directory `/build/samba-4.17.2/bin/default'
Build failed
 -> task in 'HEIMDAL_GKRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HEIM_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_HDB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMNTLM_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_NEGOEX_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_KRB5_ERR_ET' failed with exit status 1 (run with -v to display more information)
 -> task in 'HEIMDAL_K524_ERR_ET' failed with exit status 1 (run with -v to display more information)
```
