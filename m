From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tests.trivial-builders.references: Only run where supported
Date: Wed, 26 Jul 2023 16:28:12 +0000
Message-ID: <245560.patch.2adabf94a4b5@nixpkgs.nixlore.dev>
In-Reply-To: <245560@nixpkgs.nixlore.dev>
References: <245560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245560/commits/2adabf94a4b5371e6c6b0f6bf0ab8af73f4718ef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6aabd9d28ea935072b4825bbc15ef7cc40e5e36)
---
 pkgs/build-support/trivial-builders/test/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index cde2014b5adc..683f4b9fd04f 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -11,7 +11,7 @@
 
 */
 
-{ callPackage, lib }:
+{ callPackage, lib, stdenv }:
 let
   inherit (lib) recurseIntoAttrs;
 in
@@ -19,7 +19,11 @@ recurseIntoAttrs {
   concat = callPackage ./concat-test.nix {};
   linkFarm = callPackage ./link-farm.nix {};
   overriding = callPackage ../test-overriding.nix {};
-  references = callPackage ./references.nix {};
+  references =
+    # VM test not supported beyond linux yet
+    if stdenv.hostPlatform.isLinux
+    then callPackage ./references.nix {}
+    else null;
   writeCBin = callPackage ./writeCBin.nix {};
   writeScriptBin = callPackage ./writeScriptBin.nix {};
   writeShellScript = callPackage ./write-shell-script.nix {};
