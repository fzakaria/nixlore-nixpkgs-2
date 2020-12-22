From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] shards: minor cleanups
Date: Tue, 22 Dec 2020 04:19:21 +0000
Message-ID: <107369.patch.972fd05c55bc@nixpkgs.nixlore.dev>
In-Reply-To: <107369@nixpkgs.nixlore.dev>
References: <107369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107369/commits/972fd05c55bc3de1d906d5fea5a0f5ee91876d64
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/shards/default.nix   | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index dc990af910fe..cf422fc2e075 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -3,13 +3,9 @@
 , crystal_0_34
 , crystal_0_35
 }:
-
 let
-  generic = (
-    { version
-    , sha256
-    , crystal
-    }:
+  generic =
+    { version, sha256, crystal }:
 
     crystal.buildCrystalPackage {
       pname = "shards";
@@ -17,12 +13,12 @@ let
 
       src = fetchFromGitHub {
         owner = "crystal-lang";
-        repo  = "shards";
-        rev   = "v${version}";
+        repo = "shards";
+        rev = "v${version}";
         inherit sha256;
       };
 
-      # we cannot use `make` here as it would introduce a dependency on itself
+      # we cannot use `make` or `shards` here as it would introduce a cyclical dependency
       format = "crystal";
       shardsFile = ./shards.nix;
       crystalBinaries.shards.src = "./src/shards.cr";
@@ -36,10 +32,10 @@ let
         maintainers = with maintainers; [ peterhoeg ];
         inherit (crystal.meta) homepage platforms;
       };
-    }
-  );
+    };
 
-in rec {
+in
+rec {
   shards_0_11 = generic {
     version = "0.11.1";
     sha256 = "05qnhc23xbmicdl4fwyxfpcvd8jq4inzh6v7jsjjw4n76vzb1f71";
