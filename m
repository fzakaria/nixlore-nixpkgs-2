From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: enable flake usage
Date: Mon, 13 Sep 2021 05:43:24 +0000
Message-ID: <137612.patch.a371a6a5a9bd@nixpkgs.nixlore.dev>
In-Reply-To: <137612@nixpkgs.nixlore.dev>
References: <137612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137612/commits/a371a6a5a9bd9c4ac683254d26ff965e507e1b7a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 5a6b6342fa3b..f02a65658149 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ pkgs
+, lib
 , stdenv
 , buildRustCrate
 , defaultCrateOverrides
@@ -27,7 +28,7 @@ let
     };
   };
   cargo_nix = import ./Cargo.nix {
-    nixpkgs = ../../../..;
+    inherit pkgs;
     buildRustCrateForPkgs = customBuildRustCrateForPkgs;
   };
   meilisearch-http = cargo_nix.workspaceMembers."meilisearch-http".build.override {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a0be5f8ff3f..6e4ecf625bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6676,6 +6676,7 @@ with pkgs;
 
   meilisearch = callPackage ../servers/search/meilisearch {
     inherit (darwin.apple_sdk.frameworks) Security;
+    inherit pkgs;
   };
 
   memtester = callPackage ../tools/system/memtester { };
