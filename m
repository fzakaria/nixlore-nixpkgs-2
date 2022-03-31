From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] graalvmXX-ce: extract common config
Date: Thu, 31 Mar 2022 07:06:52 +0000
Message-ID: <166537.patch.440d4f9ff71f@nixpkgs.nixlore.dev>
In-Reply-To: <166537@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537/commits/440d4f9ff71f173ebcc6f0c878681eac8006459c
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graalvm/community-edition/default.nix     | 76 ++++++++-----------
 1 file changed, 30 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index d480c29317f0..634844a2b209 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -9,13 +9,6 @@ let
     inherit Foundation;
   };
 
-  commonProducts = [
-    "graalvm-ce"
-    "native-image-installable-svm"
-    "ruby-installable-svm"
-    "wasm-installable-svm"
-  ];
-
   /*
     Looks a bit ugly but makes version update in the update script using sed
     much easier
@@ -25,35 +18,45 @@ let
   graalvm11-ce-dev-version = "22.2.0-dev-20220331_1955";
   graalvm17-ce-dev-version = "22.2.0-dev-20220331_1955";
 
+  commonProducts = [
+    "graalvm-ce"
+    "native-image-installable-svm"
+    "ruby-installable-svm"
+    "wasm-installable-svm"
+  ];
+
+  baseConfig = {
+    x86_64-darwin = {
+      arch = "darwin-amd64";
+      products = commonProducts ++ [ "python-installable-svm" ];
+      version = graalvm17-ce-release-version;
+    };
+    x86_64-linux = {
+      arch = "linux-amd64";
+      products = commonProducts ++ [ "python-installable-svm" ];
+      version = graalvm17-ce-release-version;
+    };
+    aarch64-darwin = {
+      arch = "darwin-aarch64";
+      products = [
+        "graalvm-ce"
+        "native-image-installable-svm"
+      ];
+      version = graalvm17-ce-dev-version;
+    };
+  };
+
 in
 {
   inherit mkGraal;
 
   graalvm11-ce = mkGraal rec {
-    config = {
-      x86_64-darwin = {
-        arch = "darwin-amd64";
-        products = commonProducts ++ [ "python-installable-svm" ];
-        version = graalvm11-ce-release-version;
-      };
-      x86_64-linux = {
-        arch = "linux-amd64";
-        products = commonProducts ++ [ "python-installable-svm" ];
-        version = graalvm11-ce-release-version;
-      };
+    config = baseConfig // {
       aarch64-linux = {
         arch = "linux-aarch64";
         products = commonProducts;
         version = graalvm11-ce-release-version;
       };
-      aarch64-darwin = {
-        arch = "darwin-aarch64";
-        products = [
-          "graalvm-ce"
-          "native-image-installable-svm"
-        ];
-        version = graalvm11-ce-dev-version;
-      };
     };
     javaVersion = "11";
     platforms = builtins.attrNames config;
@@ -65,26 +68,7 @@ in
   # directory"/tmp/SVM-4194439592488143713"): error=0, Failed to exec spawn
   # helper: pid: 19865, exit value: 1"
   graalvm17-ce = mkGraal rec {
-    config = {
-      x86_64-darwin = {
-        arch = "darwin-amd64";
-        products = commonProducts ++ [ "python-installable-svm" ];
-        version = graalvm17-ce-release-version;
-      };
-      x86_64-linux = {
-        arch = "linux-amd64";
-        products = commonProducts ++ [ "python-installable-svm" ];
-        version = graalvm17-ce-release-version;
-      };
-      aarch64-darwin = {
-        arch = "darwin-aarch64";
-        products = [
-          "graalvm-ce"
-          "native-image-installable-svm"
-        ];
-        version = graalvm17-ce-dev-version;
-      };
-    };
+    config = baseConfig;
     javaVersion = "17";
     platforms = builtins.attrNames config;
   };
