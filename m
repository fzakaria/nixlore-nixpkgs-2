From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: allow disabling of tests
Date: Mon, 31 Jul 2023 20:05:04 +0000
Message-ID: <246408.patch.7ba92a432187@nixpkgs.nixlore.dev>
In-Reply-To: <246408@nixpkgs.nixlore.dev>
References: <246408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246408/commits/7ba92a4321876787a14950748516c0fac97bd269
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supersedes #245332

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/libraries/tpm2-tss/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 9d7cb73cc539..bbb1dae4e9cc 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -11,6 +11,8 @@ let
   # might not support the withSystemd option.
   procpsWithoutSystemd = procps.override { withSystemd = false; };
   procps_pkg = if stdenv.isLinux then procpsWithoutSystemd else procps;
+
+  runTests = (stdenv.buildPlatform == stdenv.hostPlatform);
 in
 
 stdenv.mkDerivation rec {
@@ -29,6 +31,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook autoconf-archive pkg-config doxygen perl
     shadow
+  ] ++ lib.optionals runTests [
+    # Technically check inputs, but would be required even if doCheck is disabled
+    iproute2 ibm-sw-tpm2
   ];
 
   # cmocka is checked / used(?) in the configure script
@@ -36,12 +41,12 @@ stdenv.mkDerivation rec {
   buildInputs = [ openssl json_c curl libgcrypt uthash libuuid ]
     # cmocka doesn't build with pkgsStatic, and we don't need it anyway
     # when tests are not run
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+    ++ lib.optionals runTests [
     cmocka
   ];
 
   nativeCheckInputs = [
-    cmocka which openssl procps_pkg iproute2 ibm-sw-tpm2
+    cmocka which openssl procps_pkg
   ];
 
   strictDeps = true;
@@ -70,7 +75,7 @@ stdenv.mkDerivation rec {
       --replace 'git describe --tags --always --dirty' 'echo "${version}"'
   '';
 
-  configureFlags = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
+  configureFlags = lib.optionals runTests [
     "--enable-unit"
     "--enable-integration"
   ];
