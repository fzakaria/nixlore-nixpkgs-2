From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages: fix cross-compilation
Date: Mon, 25 Sep 2023 18:37:58 +0000
Message-ID: <257306.patch.e3034973f751@nixpkgs.nixlore.dev>
In-Reply-To: <257306@nixpkgs.nixlore.dev>
References: <257306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257306/commits/e3034973f751d41bc7e378946aaa931b5dfed173
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/base.nix     | 33 ++++++++++++-------
 .../pulumi-packages/pulumi-aws-native.nix     | 11 +------
 .../admin/pulumi-packages/pulumi-command.nix  | 11 +------
 .../admin/pulumi-packages/pulumi-random.nix   |  1 +
 4 files changed, 24 insertions(+), 32 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
index 001a247379bc..75ae9f4d42d0 100644
--- a/pkgs/tools/admin/pulumi-packages/base.nix
+++ b/pkgs/tools/admin/pulumi-packages/base.nix
@@ -1,9 +1,11 @@
-{ buildGoModule
+{ lib
+, buildGoModule
+, buildPackages
 , fetchFromGitHub
 , python3Packages
 }:
 let
-  mkBasePackage =
+  mkBasePackage = buildGoModule:
     { pname
     , src
     , version
@@ -16,8 +18,6 @@ let
 
       sourceRoot = "${src.name}/provider";
 
-      subPackages = [ "cmd/${cmd}" ];
-
       doCheck = false;
 
       ldflags = [
@@ -79,10 +79,12 @@ in
 , hash
 , vendorHash
 , cmdGen
+, cmdGenArgs ? "schema"
 , cmdRes
 , extraLdflags
 , meta
 , fetchSubmodules ? false
+, terraformBridge ? false
 , ...
 }@args:
 let
@@ -91,14 +93,17 @@ let
     inherit owner repo rev hash fetchSubmodules;
   };
 
-  pulumi-gen = mkBasePackage rec {
+  pulumi-gen = mkBasePackage buildPackages.buildGoModule {
     inherit src version vendorHash extraLdflags;
 
     cmd = cmdGen;
     pname = cmdGen;
+
+    subPackages = [ "cmd/${cmdGen}" ]
+      ++ lib.optionals terraformBridge [ "cmd/${cmdRes}/generate.go" ];
   };
 in
-mkBasePackage ({
+mkBasePackage buildGoModule ({
   inherit meta src version vendorHash extraLdflags;
 
   pname = repo;
@@ -109,15 +114,19 @@ mkBasePackage ({
 
   cmd = cmdRes;
 
+  subPackages = [
+    "cmd/${cmdRes}"
+  ];
+
   postConfigure = ''
     pushd ..
-
-    chmod +w sdk/
-    ${cmdGen} schema
-
+    chmod +w sdk
+    ${cmdGen} ${cmdGenArgs}
+    popd
+  '' + lib.optionalString terraformBridge ''
+    pushd cmd/${cmdRes}
+    VERSION=v${version} generate
     popd
-
-    VERSION=v${version} go generate cmd/${cmdRes}/main.go
   '';
 
   passthru.sdks.python = mkPythonPackage {
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix b/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
index 2a0582ecb805..f7399f1e12b6 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-aws-native.nix
@@ -9,22 +9,13 @@ mkPulumiPackage rec {
   hash = "sha256-v7jNPCrjtfi9KYD4RhiphMIpV23g/CBV/sKPBkMulu0=";
   vendorHash = "sha256-Yu9tNakwXWYdrjzI6/MFRzVBhJAEOjsmq9iBAQlR0AI=";
   cmdGen = "pulumi-gen-aws-native";
+  cmdGenArgs = "schema aws-cloudformation-schema ${version}";
   cmdRes = "pulumi-resource-aws-native";
   extraLdflags = [
     "-X github.com/pulumi/${repo}/provider/pkg/version.Version=v${version}"
   ];
-
   fetchSubmodules = true;
-  postConfigure = ''
-    pushd ..
-
-    ${cmdGen} schema aws-cloudformation-schema ${version}
-
-    popd
-  '';
-
   __darwinAllowLocalNetworking = true;
-
   meta = with lib; {
     description = "Native AWS Pulumi Provider";
     homepage = "https://github.com/pulumi/pulumi-aws-native";
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-command.nix b/pkgs/tools/admin/pulumi-packages/pulumi-command.nix
index 3b181ceb05b0..f41839505276 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-command.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-command.nix
@@ -9,21 +9,12 @@ mkPulumiPackage rec {
   hash = "sha256-QrKtnpJGWoc5WwV6bnERrN3iBJpyoFKFwlqBtNNK7F8=";
   vendorHash = "sha256-HyzWPRYfjdjGGBByCc8N91qWhX2QBJoQMpudHWrkmFM=";
   cmdGen = "pulumi-gen-command";
+  cmdGenArgs = "provider/cmd/pulumi-resource-command/schema.json --version ${version}";
   cmdRes = "pulumi-resource-command";
   extraLdflags = [
     "-X github.com/pulumi/${repo}/provider/v4/pkg/version.Version=v${version}"
   ];
-
-  postConfigure = ''
-    pushd ..
-
-    ${cmdGen} provider/cmd/pulumi-resource-command/schema.json --version ${version}
-
-    popd
-  '';
-
   __darwinAllowLocalNetworking = true;
-
   meta = with lib; {
     description = "A Pulumi provider to execute commands and scripts either locally or remotely as part of the Pulumi resource model";
     homepage = "https://github.com/pulumi/pulumi-command";
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-random.nix b/pkgs/tools/admin/pulumi-packages/pulumi-random.nix
index 4248ae73dda7..677835879274 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-random.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-random.nix
@@ -13,6 +13,7 @@ mkPulumiPackage rec {
   extraLdflags = [
     "-X github.com/pulumi/${repo}/provider/v4/pkg/version.Version=v${version}"
   ];
+  terraformBridge = true;
   __darwinAllowLocalNetworking = true;
   meta = with lib; {
     description = "A Pulumi provider that safely enables randomness for resources";
