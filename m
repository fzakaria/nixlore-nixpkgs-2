From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vector: add update script to derivation
Date: Sat, 17 Dec 2022 18:14:21 +0000
Message-ID: <206579.patch.4da57ccf23eb@nixpkgs.nixlore.dev>
In-Reply-To: <206579@nixpkgs.nixlore.dev>
References: <206579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206579/commits/4da57ccf23ebfd286221cb9b8e9fa9ca22798843
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/mimir/default.nix | 2 +-
 pkgs/tools/misc/vector/default.nix        | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index e0be7b8ec68e..bb7153a301a1 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -1,5 +1,5 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests }:
-let 
+let
   pinData = lib.importJSON ./pin.json;
 in
 buildGoModule rec {
diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 7f274a0886e3..e5186c17b20e 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -103,7 +103,10 @@ rustPlatform.buildRustPackage {
     ''}
   '';
 
-  passthru = { inherit features; };
+  passthru = {
+    inherit features;
+    updateScript = ./update.sh;
+  };
 
   meta = with lib; {
     description = "A high-performance logs, metrics, and events router";
