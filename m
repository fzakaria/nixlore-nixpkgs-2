From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam -> use NixOS suid unix_chkpwd wrapper
Date: Mon, 07 Dec 2020 21:32:49 +0000
Message-ID: <106285.patch.9a65b9295085@nixpkgs.nixlore.dev>
In-Reply-To: <106285@nixpkgs.nixlore.dev>
References: <106285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106285/commits/9a65b92950856485df9f54b85043823db9ce307e
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
index fb969d7574a0..7413e9cd8fa3 100644
--- a/pkgs/os-specific/linux/pam/default.nix
+++ b/pkgs/os-specific/linux/pam/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, buildPackages, fetchurl, fetchpatch, flex, cracklib, db4 }:
+{ stdenv, buildPackages, fetchurl, fetchpatch, flex, cracklib, db4
+, ckpwdDir ? "/run/wrappers/bin" }:
 
 stdenv.mkDerivation rec {
   pname = "linux-pam";
@@ -44,7 +45,13 @@ stdenv.mkDerivation rec {
   # which is done by dlopening $out/lib/security/pam_foo.so
   # $out/etc was also missed: pam_env(login:session): Unable to open config file
 
-  preConfigure = stdenv.lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
+  preConfigure = ''
+      # the unix_chkpwd binary needs to be suid to check /etc/shadow. NixOS
+      # builds a suid wrapper in /run/wrappers/bin/ for unix_chkpwd, use that
+      # instead of trying to use the one installed into the store.
+      sed -e 's%$(sbindir)/unix_chkpwd%${ckpwdDir}/unix_chkpwd%' -i modules/pam_unix/Makefile.am
+      sed -e 's%$(sbindir)/unix_chkpwd%${ckpwdDir}/unix_chkpwd%' -i modules/pam_unix/Makefile.in
+  '' + stdenv.lib.optionalString (stdenv.hostPlatform.libc == "musl") ''
       # export ac_cv_search_crypt=no
       # (taken from Alpine linux, apparently insecure but also doesn't build O:))
       # disable insecure modules
