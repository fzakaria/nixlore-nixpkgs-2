From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] php: move substituteInPlace to postPatch
Date: Mon, 01 Jun 2020 21:25:37 +0000
Message-ID: <89329.patch.6b7b923670da@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/6b7b923670da7b202b731fba3c1de86227d9c40f
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index dd2cf0c466ce..4e90cf92f2fc 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -209,12 +209,7 @@ let
 
           hardeningDisable = [ "bindnow" ];
 
-          postPatch = lib.optionalString (lib.versionOlder version "7.4") ''
-            # https://bugs.php.net/bug.php?id=79159
-            substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
-          '';
-
-          preConfigure =
+          postPatch =
           # Don't record the configure flags since this causes unnecessary
           # runtime dependencies
           ''
@@ -224,7 +219,17 @@ let
                 --replace '@CONFIGURE_OPTIONS@' "" \
                 --replace '@PHP_LDFLAGS@' ""
             done
+          '' + lib.optionalString (lib.versionOlder version "7.4")
+            # https://bugs.php.net/bug.php?id=79159
+          ''
+            substituteInPlace ./acinclude.m4 --replace "AC_PROG_YACC" "AC_CHECK_PROG(YACC, bison, bison)"
+          '' + lib.optionalString stdenv.isDarwin
+          ''
+            substituteInPlace configure --replace "-lstdc++" "-lc++"
+          '';
 
+          preConfigure =
+          ''
             export EXTENSION_DIR=$out/lib/php/extensions
           ''
           # PKG_CONFIG need not be a relative path
@@ -239,8 +244,6 @@ let
             if test -f $src/genfiles; then
               ./genfiles
             fi
-          '' + lib.optionalString stdenv.isDarwin ''
-            substituteInPlace configure --replace "-lstdc++" "-lc++"
           '';
 
           preInstall = lib.optionalString pearSupport ''
