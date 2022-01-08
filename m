From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.openssh: fix static build
Date: Sat, 08 Jan 2022 20:47:50 +0000
Message-ID: <154048.patch.8a81d0fe5d06@nixpkgs.nixlore.dev>
In-Reply-To: <154048@nixpkgs.nixlore.dev>
References: <154048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154048/commits/8a81d0fe5d068ea896b30816c3d64bf80785b950
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 29 ++++++++++++------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 229edd37eeef..4b30ff90fb94 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -26,6 +26,7 @@
 , libfido2
 , hostname
 , nixosTests
+, pkgsStatic
 , withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl
 , linkOpenssl ? true
 }:
@@ -64,21 +65,18 @@ stdenv.mkDerivation rec {
     # to use: `configure' wants `gcc', but `make' wants `ld'.
     unset LD
   ''
-  # Upstream build system does not support static build, so we fall back
-  # on fragile patching of configure script.
-  #
-  # libedit is found by pkg-config, but without --static flag, required
-  # to get also transitive dependencies for static linkage, hence sed
-  # expression.
-  #
-  # Kerberos can be found either by krb5-config or by fall-back shell
-  # code in openssh's configure.ac. Neither of them support static
-  # build, but patching code for krb5-config is simpler, so to get it
-  # into PATH, libkrb5.dev is added into buildInputs.
+  # Upstream configure script does not understand that we are building
+  # statically, and pkg-config must be invoked differently.
   + optionalString stdenv.hostPlatform.isStatic ''
     sed -i "s,PKGCONFIG --libs,PKGCONFIG --libs --static,g" configure
-    sed -i 's#KRB5CONF --libs`#KRB5CONF --libs` -lkrb5support -lkeyutils#g' configure
-    sed -i 's#KRB5CONF --libs gssapi`#KRB5CONF --libs gssapi` -lkrb5support -lkeyutils#g' configure
+  '';
+
+  # Link dependencies of -lkrb5. Upstream build system does not handle it.
+  postConfigure = optionalString stdenv.hostPlatform.isStatic ''
+      sed -i -r -e 's/-lkrb5 /-lkrb5 -lkrb5support -lkeyutils /g' \
+                -e 's/-lkrb5$/-lkrb5 -lkrb5support -lkeyutils /g' \
+          Makefile
+      sed -i -r -e 's/^LIBS=/LIBS=-laudit /' Makefile
   '';
 
   # I set --disable-strip because later we strip anyway. And it fails to strip
@@ -107,7 +105,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
   enableParallelChecking = false;
   checkInputs = optional (!stdenv.isDarwin) hostname;
-  preCheck = ''
+  preCheck = lib.optionalString (!stdenv.hostPlatform.isStatic) (''
     # construct a dummy HOME
     export HOME=$(realpath ../dummy-home)
     mkdir -p ~/.ssh
@@ -150,7 +148,7 @@ stdenv.mkDerivation rec {
 
     # set up NIX_REDIRECTS for direct invocations
     set -a; source ~/.ssh/environment.base; set +a
-  '';
+  '');
   # integration tests hard to get working on darwin with its shaky
   # sandbox
   # t-exec tests fail on musl
@@ -172,6 +170,7 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     borgbackup-integration = nixosTests.borgbackup;
+    static = pkgsStatic.openssh;
   };
 
   meta = {
