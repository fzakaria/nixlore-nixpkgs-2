From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-cdk-local: init at 2.15.0
Date: Wed, 05 Oct 2022 16:26:55 +0000
Message-ID: <194609.patch.6eeac7b2e277@nixpkgs.nixlore.dev>
In-Reply-To: <194609@nixpkgs.nixlore.dev>
References: <194609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194609/commits/6eeac7b2e277984b6b8411c942bc65c2204f65af
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thin wrapper script for using the AWS CDK CLI with LocalStack

See https://github.com/localstack/aws-cdk-local
---
 .../node-packages/main-programs.nix           |  1 +
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 21 +++++++++++++++++++
 pkgs/development/node-packages/overrides.nix  |  8 +++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 33 insertions(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index db729f0e1c39..3b554d7a3682 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -33,6 +33,7 @@
   "@webassemblyjs/wasm-text-gen-1.11.1" = "wasmgen";
   "@webassemblyjs/wast-refmt-1.11.1" = "wast-refmt";
   aws-cdk = "cdk";
+  aws-cdk-local = "cdklocal";
   balanceofsatoshis = "bos";
   carbon-now-cli = "carbon-now";
   cdk8s-cli = "cdk8s";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index e3dc41ba5886..e76261a7a3fe 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -36,6 +36,7 @@
 , "auto-changelog"
 , "aws-azure-login"
 , "aws-cdk"
+, "aws-cdk-local"
 , "awesome-lint"
 , "balanceofsatoshis"
 , "bash-language-server"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index edfa98c37478..894f3d29551f 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -87894,6 +87894,27 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  aws-cdk-local = nodeEnv.buildNodePackage {
+    name = "aws-cdk-local";
+    packageName = "aws-cdk-local";
+    version = "2.15.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/aws-cdk-local/-/aws-cdk-local-2.15.0.tgz";
+      sha512 = "Wsexx+2yohaEuvC25DcU/MD1wbj9XjHfYfBI67PE2wNo+NZFeZ4T66rvKhYXLDBMKF6kGhTRzjXis6GPwUZvtg==";
+    };
+    dependencies = [
+      sources."diff-5.1.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "CDK Toolkit for use with LocalStack";
+      homepage = "https://github.com/localstack/aws-cdk-local#readme";
+      license = "Apache-2.0";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   awesome-lint = nodeEnv.buildNodePackage {
     name = "awesome-lint";
     packageName = "awesome-lint";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 496e80c175a2..835a659cff79 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -81,6 +81,14 @@ final: prev: {
     meta = oldAttrs.meta // { platforms = lib.platforms.linux; };
   });
 
+  aws-cdk-local = prev.aws-cdk-local.override {
+    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
+    postInstall = ''
+      wrapProgram "$out/bin/cdklocal" \
+        --prefix NODE_PATH : ${final.aws-cdk}/lib/node_modules
+    '';
+  };
+
   balanceofsatoshis = prev.balanceofsatoshis.override {
     nativeBuildInputs = [ pkgs.installShellFiles ];
     postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc079a7831f..ddd98b220b5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18019,6 +18019,8 @@ with pkgs;
 
   aws-c-sdkutils = callPackage ../development/libraries/aws-c-sdkutils { };
 
+  aws-cdk-local = nodePackages.aws-cdk-local;
+
   aws-checksums = callPackage ../development/libraries/aws-checksums { };
 
   aws-crt-cpp = callPackage ../development/libraries/aws-crt-cpp { };
