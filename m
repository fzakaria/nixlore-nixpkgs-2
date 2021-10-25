From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] stdenv: fix use of sharedextensions
Date: Mon, 25 Oct 2021 13:44:52 +0000
Message-ID: <142860.patch.ee064fe1a40e@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/ee064fe1a40e2a876329367bc2bb646ff4d07237
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 2 +-
 pkgs/development/libraries/openssl/chacha.nix   | 2 +-
 pkgs/development/libraries/openssl/default.nix  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 4a5381ed1e76..eea538a94b3a 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     make $installFlags install -C contrib/slapd-modules/passwd/sha2
     make $installFlags install -C contrib/slapd-modules/passwd/pbkdf2
     make $installFlags install-lib -C contrib/slapd-modules/passwd/argon2
-    chmod +x "$out"/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary}
+    chmod +x "$out"/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/openssl/chacha.nix b/pkgs/development/libraries/openssl/chacha.nix
index 6891befb51dd..880c83f59449 100644
--- a/pkgs/development/libraries/openssl/chacha.nix
+++ b/pkgs/development/libraries/openssl/chacha.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
   postInstall = ''
     # If we're building dynamic libraries, then don't install static
     # libraries.
-    if [ -n "$(echo $out/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
+    if [ -n "$(echo $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
         rm "$out/lib/"*.a
     fi
 
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 1be6ea7eb355..31d474dc4577 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -130,7 +130,7 @@ let
     lib.optionalString (!static) ''
       # If we're building dynamic libraries, then don't install static
       # libraries.
-      if [ -n "$(echo $out/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
+      if [ -n "$(echo $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
           rm "$out/lib/"*.a
       fi
     '' + lib.optionalString (!stdenv.hostPlatform.isWindows)
