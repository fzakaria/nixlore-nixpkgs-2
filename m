From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixUnstable: patch to work around NixOS/nix#4235
Date: Thu, 05 Nov 2020 14:28:58 +0000
Message-ID: <102932.patch.5fcf9c59670f@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932/commits/5fcf9c59670f5a301255fa1fe89ff88061bc5b40
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index edca8d3bf83d..f66817c79813 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,4 +1,5 @@
 { lib, fetchurl, fetchFromGitHub, callPackage
+, fetchpatch
 , storeDir ? "/nix/store"
 , stateDir ? "/nix/var"
 , confDir ? "/etc"
@@ -197,9 +198,9 @@ in rec {
     inherit storeDir stateDir confDir boehmgc;
   });
 
-  nixUnstable = lib.lowPrio (callPackage common rec {
+  nixUnstable = lib.lowPrio ((callPackage common rec {
     name = "nix-2.4${suffix}";
-    suffix = "pre20201105_cdc840d";
+    suffix = "pre20201105_cdc840d_patched";
 
     src = fetchFromGitHub {
       owner = "NixOS";
@@ -209,7 +210,13 @@ in rec {
     };
 
     inherit storeDir stateDir confDir boehmgc;
-  });
+  }).overrideAttrs(o: { patches = [
+      # Revert e8c3795 to work around https://github.com/NixOS/nix/issues/4235
+      (fetchpatch {
+        url = "https://github.com/hercules-ci/nix/commit/f9e9839bce403f99734682a1eb3e98b14fef7c17.patch";
+        sha256 = "0fwkagky9bqx0yvfj7syb6ksk35k9508cvidwwxr60x0jv2zj45b";
+      })
+    ]; }));
 
   nixFlakes = nixUnstable;
 
