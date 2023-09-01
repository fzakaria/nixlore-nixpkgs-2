From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.perlnavigator: init at 0.6.0
Date: Fri, 01 Sep 2023 17:48:01 +0000
Message-ID: <252821.patch.dc9436488960@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821/commits/dc943648896069d39951fca19f976b8bc679338a
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 28 +++++++++++++++++++
 pkgs/development/node-packages/overrides.nix  |  8 ++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 39 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index af55cfddee188..98ac3e03d37a3 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -211,6 +211,7 @@
 , "patch-package"
 , "peerflix"
 , "peerflix-server"
+, "perlnavigator"
 , "pkg"
 , "pm2"
 , "pnpm"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 35bbb65656a12..96178af2183c6 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -104451,6 +104451,34 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  perlnavigator = nodeEnv.buildNodePackage {
+    name = "perlnavigator";
+    packageName = "perlnavigator-server";
+    version = "0.6.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/perlnavigator-server/-/perlnavigator-server-0.6.0.tgz";
+      sha512 = "sha512-EcpWHDRM65ltgJilXg0q1DxNO/GrNWzN6S3P4me5SzCQ6mSIOGnNwqS6Z+tf+ir1zzkcHWhpywn7Qy1UXQyetA==";
+    };
+    dependencies = [
+      sources."nanoid-3.3.6"
+      sources."lru-cache-6.0.0"
+      sources."yallist-4.0.0"
+      sources."vscode-jsonrpc-8.1.0"
+      sources."vscode-languageserver-7.0.0"
+      sources."vscode-languageserver-protocol-3.17.3"
+      sources."vscode-languageserver-textdocument-1.0.10"
+      sources."vscode-languageserver-types-3.17.3"
+      sources."vscode-uri-1.0.8"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Provides syntax checking, autocompletion, perlcritic, code navigation, hover for Perl";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   pkg = nodeEnv.buildNodePackage {
     name = "pkg";
     packageName = "pkg";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 4b94a320362e9..4c8af11091551 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -266,6 +266,14 @@ final: prev: {
     '';
   };
 
+  perlnavigator = prev.perlnavigator.override {
+    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
+    postInstall = ''
+      makeWrapper '${nodejs}/bin/node' "$out/bin/perlnavigator" \
+        --add-flags "$out/lib/node_modules/perlnavigator-server/out/server.js"
+    '';
+  };
+
   pnpm = prev.pnpm.override {
     nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aecbd7eeb1ec0..2b58bfeb3cc00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26237,6 +26237,8 @@ with pkgs;
 
   perlcritic = perlPackages.PerlCritic;
 
+  perlnavigator = nodePackages.perlnavigator;
+
   sqitchMysql = (callPackage ../development/tools/misc/sqitch {
     mysqlSupport = true;
   }).overrideAttrs { pname = "sqitch-mysql"; };
