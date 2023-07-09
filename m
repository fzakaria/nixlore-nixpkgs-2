From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lineselect: 0.1.3 -> 0.1.6
Date: Sun, 09 Jul 2023 14:19:14 +0000
Message-ID: <242481.patch.2d69c0df8f6f@nixpkgs.nixlore.dev>
In-Reply-To: <242481@nixpkgs.nixlore.dev>
References: <242481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242481/commits/2d69c0df8f6fb760e75192beb4c58433f8855e3f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chfritz/lineselect/compare/v0.1.3...v0.1.6
---
 pkgs/tools/misc/lineselect/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/lineselect/default.nix b/pkgs/tools/misc/lineselect/default.nix
index ed6ebe62ff13..ff3aeedcf93d 100644
--- a/pkgs/tools/misc/lineselect/default.nix
+++ b/pkgs/tools/misc/lineselect/default.nix
@@ -1,20 +1,32 @@
 { lib
 , buildNpmPackage
 , fetchFromGitHub
+, makeBinaryWrapper
+, nodejs
 }:
 
 buildNpmPackage rec {
   pname = "lineselect";
-  version = "0.1.3";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "chfritz";
     repo = "lineselect";
     rev = "v${version}";
-    hash = "sha256-qEAfXBqIuEJ7JPowEJrmo2+xSrLRfhfktAd1Q7NDnAI=";
+    hash = "sha256-dCmLD4Wjsdlta2xsFCMj1zWQr4HWCfcWsKVmrTND4Yw=";
   };
 
-  npmDepsHash = "sha256-y4J/EuOHVQHDCId6WTcphNY4LxMyNIGkXeEUoHRaYos=";
+  npmDepsHash = "sha256-wBtswfXtJTI7um0HZQk1YygpSggZ4j0/7IBcJiQpOUY=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs} $out/bin/lineselect \
+      --set FORCE_COLOR 2 \
+      --add-flags $out/lib/node_modules/lineselect/dist/cli.js
+  '';
 
   meta = with lib; {
     description = "Shell utility to interactively select lines from stdin";
