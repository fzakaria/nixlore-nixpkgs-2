From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix package definition
Date: Thu, 10 Aug 2023 09:22:19 +0000
Message-ID: <248320.patch.13051a758880@nixpkgs.nixlore.dev>
In-Reply-To: <248320@nixpkgs.nixlore.dev>
References: <248320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248320/commits/13051a758880b999598ec284bc992778314ad86d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen Guo <yguo@posteo.net>
---
 .../libraries/libcanlock/default.nix          | 15 +++-------
 pkgs/servers/news/inn/default.nix             | 29 ++++++++-----------
 2 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/libraries/libcanlock/default.nix b/pkgs/development/libraries/libcanlock/default.nix
index 450bc55239d4..f59a3289b7f4 100644
--- a/pkgs/development/libraries/libcanlock/default.nix
+++ b/pkgs/development/libraries/libcanlock/default.nix
@@ -5,16 +5,12 @@
 , fetchurl
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   version = "3.3.0";
   pname = "libcanlock";
 
-in stdenv.mkDerivation {
-  inherit version pname;
-
   src = fetchurl {
-    url =
-      "https://micha.freeshell.org/libcanlock/src/libcanlock-${version}.tar.bz2";
+    url = "https://micha.freeshell.org/libcanlock/src/libcanlock-${finalAttrs.version}.tar.bz2";
     hash = "sha256-pwn1nWYRAxwpO0g8+gvmw31saCIMyUruROSp6r92mI0=";
   };
 
@@ -23,14 +19,11 @@ in stdenv.mkDerivation {
     flex
   ];
 
-  buildInputs = [ ];
-
   meta = {
-    description =
-      " A standalone RFC 8315 Netnews Cancel-Lock implementation for Unix";
+    description = "A standalone RFC 8315 Netnews Cancel-Lock implementation for Unix";
     homepage = "https://micha.freeshell.org/libcanlock/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.ne9z ];
   };
-}
+})
diff --git a/pkgs/servers/news/inn/default.nix b/pkgs/servers/news/inn/default.nix
index 6f873fd64bfc..7e67576217bc 100644
--- a/pkgs/servers/news/inn/default.nix
+++ b/pkgs/servers/news/inn/default.nix
@@ -45,16 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-sendmail=${sendmailPath}"
     "--enable-largefiles"
-  ] ++ (if withKrb5 then
-    [ "--with-krb5" ]
-  else if withPerl then
-    [ "--with-perl" ]
-  else if withPython3 then
-    [ "--with-python" ]
-  else if withSASL then
-    [ "--with-sasl" ]
-  else
-    [ ]);
+  ]
+  ++ (lib.optional withKrb5 "--with-krb5")
+  ++ (lib.optional withPerl "--with-perl")
+  ++ (lib.optional withPython3 "--with-python")
+  ++ (lib.optional withSASL "--with-sasl");
 
   propagatedBuildInputs = builtins.attrValues {
     inherit (perlPackages) MIMETools GD Encode DBDSQLite;
@@ -73,13 +68,13 @@ stdenv.mkDerivation (finalAttrs: {
     wget
     ncftp
   ]
-  ++ (lib.optional withBdb [ db62 ])
-  ++ (lib.optional withPam [ pam ])
-  ++ (lib.optional withSQLite3 [ sqlite ])
-  ++ (lib.optional withZlib [ zlib ])
-  ++ (lib.optional withCanlock [ libcanlock ])
-  ++ (lib.optional withOpenSSL [ openssl ])
-  ++ (lib.optional withSystemd [ systemd ]);
+  ++ (lib.optional withBdb db62)
+  ++ (lib.optional withPam pam)
+  ++ (lib.optional withSQLite3 sqlite)
+  ++ (lib.optional withZlib zlib)
+  ++ (lib.optional withCanlock libcanlock)
+  ++ (lib.optional withOpenSSL openssl)
+  ++ (lib.optional withSystemd systemd);
 
   preInstall = ''
     export CHOWNPROG=set CHGRPPROG=set
