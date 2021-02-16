From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix package override
Date: Tue, 16 Feb 2021 11:07:02 +0000
Message-ID: <113294.patch.155e39411495@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294/commits/155e394114956f10a1ed624ffdfb1e7a49fde752
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 24b733c773ae..88e6582ab1da 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -95,7 +95,7 @@ let
       '';
     };
 
-    coc-imselect = super.coc-imselect.override {
+    coc-imselect = coc.coc-imselect.override {
       meta.broken = since "10";
     };
 
@@ -141,7 +141,7 @@ let
       dependencies = builtins.filter (d: d.packageName != "@expo/traveling-fastlane-${if stdenv.isLinux then "darwin" else "linux"}") attrs.dependencies;
     });
 
-    git-ssb = super.git-ssb.override {
+    git-ssb = ssb.git-ssb.override {
       buildInputs = [ self.node-gyp-build ];
       meta.broken = since "10";
     };
@@ -264,7 +264,7 @@ let
       '';
     };
 
-    ssb-server = super.ssb-server.override {
+    ssb-server = ssb.ssb-server.override {
       buildInputs = [ pkgs.automake pkgs.autoconf self.node-gyp-build ];
       meta.broken = since "10";
     };
@@ -297,7 +297,7 @@ let
       '';
     };
 
-    vega-cli = super.vega-cli.override {
+    vega-cli = vega.vega-cli.override {
       nativeBuildInputs = [ pkgs.pkg-config ];
       buildInputs = with pkgs; [
         super.node-pre-gyp
@@ -308,7 +308,7 @@ let
       ];
     };
 
-    vega-lite = super.vega-lite.override {
+    vega-lite = vega.vega-lite.override {
         # npx tries to install vega from scratch at vegalite runtime if it
         # can't find it. We thus replace it with a direct call to the nix
         # derivation. This might not be necessary anymore in future vl
