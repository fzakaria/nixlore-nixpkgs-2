From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-yarn-deps: add nix dependency
Date: Sat, 23 Oct 2021 14:08:53 +0000
Message-ID: <142664.patch.eb265ab64a15@nixpkgs.nixlore.dev>
In-Reply-To: <142664@nixpkgs.nixlore.dev>
References: <142664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142664/commits/eb265ab64a15a0cdd7c01effcbc2d4ecd5b6da10
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes "Error: spawn nix-hash ENOENT"
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 03be881311fb..91aae055f6ad 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, makeWrapper, coreutils, nix-prefetch-git, fetchurl, nodejs-slim, prefetch-yarn-deps, cacert, callPackage }:
+{ stdenv, lib, makeWrapper, coreutils, nix-prefetch-git, fetchurl, nodejs-slim, prefetch-yarn-deps, cacert, callPackage, nix }:
 
 let
   yarnpkg-lockfile-tar = fetchurl {
@@ -13,7 +13,7 @@ in {
     dontUnpack = true;
 
     nativeBuildInputs = [ makeWrapper ];
-    buildInputs = [ coreutils nix-prefetch-git nodejs-slim ];
+    buildInputs = [ coreutils nix-prefetch-git nodejs-slim nix ];
 
     buildPhase = ''
       runHook preBuild
@@ -33,7 +33,7 @@ in {
       mkdir -p $out/bin
       cp -r libexec $out
       makeWrapper $out/libexec/index.js $out/bin/prefetch-yarn-deps \
-        --prefix PATH : ${lib.makeBinPath [ coreutils nix-prefetch-git ]}
+        --prefix PATH : ${lib.makeBinPath [ coreutils nix-prefetch-git nix ]}
 
       runHook postInstall
     '';
