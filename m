From: "Cassandra Comar" <cassandra@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xanmod-kernels: remove LRNG option & bump versions
Date: Sat, 18 Jun 2022 16:34:48 +0000
Message-ID: <178165.patch.86ddf6d85b50@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165/commits/86ddf6d85b503dcd49d33bb3935b8a63f549e631
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this option was removed from stable in 5.15.45:
https://github.com/xanmod/linux/commit/181bccbacc4fef6f67cc6cbf3441a86df3f32481

and it's long been gone from edge.
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 90136f252405..d9f5f4e61840 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -2,9 +2,9 @@
 
 let
   stableVariant = {
-    version = "5.15.43";
+    version = "5.15.47";
     suffix = "xanmod1";
-    hash = "sha256-MeH9RUPDiuN22eAZ18v+N3aIT18dQ3FnTkcQV0MjB4k=";
+    hash = "sha256-B7WPFY9SnqL3nwNxxXPjxdRAYMT8H5OpwQsZIRm5aD0=";
   };
 
   devVariant = {
@@ -14,9 +14,9 @@ let
   };
 
   edgeVariant = {
-    version = "5.18.1";
+    version = "5.18.4";
     suffix = "xanmod1";
-    hash = "sha256-dqvB4F2S7cklSJ7XTUNvWVKTsZGLevOXME5lvhmfyis=";
+    hash = "sha256-giVzl7r/1Ce824wEoW61yeBcmQmlkVuPtqGQR80ORZY=";
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
@@ -45,9 +45,6 @@ let
         # AMD P-state driver
         X86_AMD_PSTATE = yes;
 
-        # Linux RNG framework
-        LRNG = whenOlder "5.18" yes;
-
         # Paragon's NTFS3 driver
         NTFS3_FS = module;
         NTFS3_LZX_XPRESS = yes;
