From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpExtensions.datadog_trace: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 14:45:16 +0000
Message-ID: <242655.patch.020b80bf26f1@nixpkgs.nixlore.dev>
In-Reply-To: <242655@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655/commits/020b80bf26f1d83dde192264c95b516390f3b2e6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/datadog_trace/default.nix    | 20 +++++++++----------
 pkgs/top-level/php-packages.nix               |  5 ++---
 2 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index c026913d2165..c7f39424008a 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, php
+, buildPecl
 , cargo
 , rustc
 , fetchFromGitHub
@@ -8,12 +8,10 @@
 , curl
 , pcre2
 , libiconv
-, CoreFoundation
-, Security
-, Libsystem
+, darwin
 }:
 
-php.buildPecl rec {
+buildPecl rec {
   pname = "datadog_trace";
   version = "0.89.0";
 
@@ -37,14 +35,14 @@ php.buildPecl rec {
   nativeBuildInputs = [
     cargo
     rustc
-    rustPlatform.bindgenHook
-    rustPlatform.cargoSetupHook
+    darwin.apple_sdk_11_0.rustPlatform.bindgenHook
+    darwin.apple_sdk_11_0.rustPlatform.cargoSetupHook
   ];
 
   buildInputs = [ curl pcre2 ] ++ lib.optionals stdenv.isDarwin [
-    CoreFoundation
-    Security
-    Libsystem
+    darwin.apple_sdk_11_0.frameworks.CoreFoundation
+    darwin.apple_sdk_11_0.frameworks.Security
+    darwin.apple_sdk_11_0.Libsystem
     libiconv
   ];
 
@@ -52,7 +50,7 @@ php.buildPecl rec {
     changelog = "https://github.com/DataDog/dd-trace-php/blob/${src.rev}/CHANGELOG.md";
     description = "Datadog Tracing PHP Client";
     homepage = "https://github.com/DataDog/dd-trace-php";
-    license = with lib.licenses; [ asl20 /* or */ bsd3 ];
+    license = with lib.licenses; [ asl20 bsd3 ];
     maintainers = lib.teams.php.members;
   };
 }
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 03ab21fe4b28..f63a5f474260 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -222,9 +222,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     couchbase = callPackage ../development/php-packages/couchbase { };
 
-    datadog_trace = pkgs.darwin.apple_sdk_11_0.callPackage ../development/php-packages/datadog_trace {
-      inherit (pkgs.darwin.apple_sdk_11_0.frameworks) Security CoreFoundation;
-      inherit (pkgs.darwin.apple_sdk_11_0) Libsystem;
+    datadog_trace = callPackage ../development/php-packages/datadog_trace {
+      inherit (pkgs) darwin;
     };
 
     ds = callPackage ../development/php-packages/ds { };
