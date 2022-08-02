From: "lvitaly" <lvitalii@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.parcel: fix
Date: Tue, 02 Aug 2022 21:27:32 +0000
Message-ID: <184901.patch.86fd054fc68d@nixpkgs.nixlore.dev>
In-Reply-To: <184901@nixpkgs.nixlore.dev>
References: <184901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184901/commits/86fd054fc68da40ef42127367c98006233db7bbf
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 pkgs/development/node-packages/overrides.nix      | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 0be9b1a27f42..51e838c07343 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -222,6 +222,7 @@
 , "nijs"
 , "node-gyp"
 , "node-gyp-build"
+, "node-gyp-build-optional-packages"
 , "node-inspector"
 , "node-pre-gyp"
 , "node-red"
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 019d7815d8f3..19df15a59139 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -309,7 +309,10 @@ final: prev: {
   };
 
   parcel = prev.parcel.override {
-    buildInputs = [ final.node-gyp-build ];
+    buildInputs = [
+      final.node-gyp-build
+      final.node-gyp-build-optional-packages
+    ];
     preRebuild = ''
       sed -i -e "s|#!/usr/bin/env node|#! ${nodejs}/bin/node|" node_modules/node-gyp-build/bin.js
     '';
