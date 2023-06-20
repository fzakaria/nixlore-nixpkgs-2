From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lowdown: make assertions in postInstall prettier
Date: Tue, 20 Jun 2023 07:56:00 +0000
Message-ID: <238723.patch.ba4425c7dd57@nixpkgs.nixlore.dev>
In-Reply-To: <238723@nixpkgs.nixlore.dev>
References: <238723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238723/commits/ba4425c7dd576553e6e75c9e9a65e59f64931ac7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0057e72fc40700d06f62421fff133d712edf05d)
---
 pkgs/tools/typesetting/lowdown/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index dde9e5ac9ce6..e4c904fffbc6 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fixDarwinDylibNames, which
+{ lib, stdenv, fetchurl, fixDarwinDylibNames, which, dieHook
 , enableShared ? !(stdenv.hostPlatform.isStatic)
 , enableStatic ? stdenv.hostPlatform.isStatic
 # for passthru.tests
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha512 = "1cizrzmldi7lrgdkpn4b6skp1b5hz2jskkbcbv9k6lmz08clm02gyifh7fgd8j2rklqsim34n5ifyg83xhsjzd57xqjys1ccjdn3a5m";
   };
 
-  nativeBuildInputs = [ which ]
+  nativeBuildInputs = [ which dieHook ]
     ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
   preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
@@ -52,9 +52,8 @@ stdenv.mkDerivation rec {
 
     # Check that soVersion is up to date even if we are not on darwin
     lib.optionalString (enableShared && !stdenv.isDarwin) ''
-      set -x
-      test -f $lib/lib/liblowdown.so.${soVersion}
-      set +x
+      test -f $lib/lib/liblowdown.so.${soVersion} || \
+        die "postInstall: expected $lib/lib/liblowdown.so.${soVersion} is missing"
     ''
     # Fix lib extension so that fixDarwinDylibNames detects it, see
     # <https://github.com/kristapsdz/lowdown/issues/87#issuecomment-1532243650>.
@@ -63,7 +62,8 @@ stdenv.mkDerivation rec {
       mv "$lib/lib/liblowdown.so.${soVersion}" "$darwinDylib"
 
       # Make sure we are re-creating a symbolic link here
-      test -L "$lib/lib/liblowdown.so"
+      test -L "$lib/lib/liblowdown.so" || \
+        die "postInstall: expected $lib/lib/liblowdown.so to be a symlink"
       ln -s "$darwinDylib" "$lib/lib/liblowdown.dylib"
       rm "$lib/lib/liblowdown.so"
     '';
