From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] trivial-builders: Move test list closer
Date: Wed, 26 Jul 2023 16:28:11 +0000
Message-ID: <245560.patch.b1c42ec1e624@nixpkgs.nixlore.dev>
In-Reply-To: <245560@nixpkgs.nixlore.dev>
References: <245560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245560/commits/b1c42ec1e624a95785b61189eec6f21b95a56921
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89bdfd468735de3c526da5203d3a6731b1a285d1)
---
 .../trivial-builders/test/default.nix         | 29 +++++++++++++++++++
 pkgs/test/default.nix                         | 13 +--------
 2 files changed, 30 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/build-support/trivial-builders/test/default.nix

diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
new file mode 100644
index 000000000000..cde2014b5adc
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -0,0 +1,29 @@
+/*
+  Run all tests with:
+
+      cd nixpkgs
+      nix-build -A tests.trivial-builders
+
+  or run a specific test with:
+
+      cd nixpkgs
+      nix-build -A tests.trivial-builders.foo
+
+*/
+
+{ callPackage, lib }:
+let
+  inherit (lib) recurseIntoAttrs;
+in
+recurseIntoAttrs {
+  concat = callPackage ./concat-test.nix {};
+  linkFarm = callPackage ./link-farm.nix {};
+  overriding = callPackage ../test-overriding.nix {};
+  references = callPackage ./references.nix {};
+  writeCBin = callPackage ./writeCBin.nix {};
+  writeScriptBin = callPackage ./writeScriptBin.nix {};
+  writeShellScript = callPackage ./write-shell-script.nix {};
+  writeShellScriptBin = callPackage ./writeShellScriptBin.nix {};
+  writeStringReferencesToFile = callPackage ./writeStringReferencesToFile.nix {};
+  writeTextFile = callPackage ./write-text-file.nix {};
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 141b4c67fbeb..6bfa1c4393c4 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -66,18 +66,7 @@ with pkgs;
 
   cuda = callPackage ./cuda { };
 
-  trivial-builders = recurseIntoAttrs {
-    writeCBin = callPackage ../build-support/trivial-builders/test/writeCBin.nix {};
-    writeScriptBin = callPackage ../build-support/trivial-builders/test/writeScriptBin.nix {};
-    writeStringReferencesToFile = callPackage ../build-support/trivial-builders/test/writeStringReferencesToFile.nix {};
-    writeTextFile = callPackage ../build-support/trivial-builders/test/write-text-file.nix {};
-    writeShellScript = callPackage ../build-support/trivial-builders/test/write-shell-script.nix {};
-    writeShellScriptBin = callPackage ../build-support/trivial-builders/test/writeShellScriptBin.nix {};
-    references = callPackage ../build-support/trivial-builders/test/references.nix {};
-    overriding = callPackage ../build-support/trivial-builders/test-overriding.nix {};
-    concat = callPackage ../build-support/trivial-builders/test/concat-test.nix {};
-    linkFarm = callPackage ../build-support/trivial-builders/test/link-farm.nix {};
-  };
+  trivial-builders = callPackage ../build-support/trivial-builders/test/default.nix {};
 
   writers = callPackage ../build-support/writers/test.nix {};
 
