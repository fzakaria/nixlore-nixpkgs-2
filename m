From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flake: use the pure nixpkgs entrypoint
Date: Tue, 28 Mar 2023 10:16:34 +0000
Message-ID: <223545.patch.7667c8adf8f7@nixpkgs.nixlore.dev>
In-Reply-To: <223545@nixpkgs.nixlore.dev>
References: <223545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223545/commits/7667c8adf8f7b4c6d5382f73e5541974db9ca61c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't spend time looking up environment variables when they are not
needed.

Even when using --impure, we only care about the NIXPKGS_ALLOW_UNFREE
and other check vars, which are not part of impure.nix
---
 flake.nix                  | 2 +-
 pkgs/top-level/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..3fc3ee4421a0 100644
--- a/flake.nix
+++ b/flake.nix
@@ -53,7 +53,7 @@
       # attribute it displays `omitted` instead of evaluating all packages,
       # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
       # information rich.
-      legacyPackages = forAllSystems (system: import ./. { inherit system; });
+      legacyPackages = forAllSystems (system: import ./pkgs/top-level { inherit system; });
 
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ae82711ce1cd..ef72b30299f4 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -58,7 +58,7 @@ let
   # Rename the function arguments
   localSystem0 = localSystem;
   crossSystem0 = crossSystem;
-
+  config0 = config;
 in let
   lib = import ../../lib;
 
@@ -71,11 +71,11 @@ in let
     lib.foldr (x: throwIfNot (lib.isFunction x) "All crossOverlays passed to nixpkgs must be functions.") (r: r) crossOverlays
     ;
 
-  localSystem = lib.systems.elaborate args.localSystem;
+  localSystem = lib.systems.elaborate localSystem0;
 
   # Condition preserves sharing which in turn affects equality.
   crossSystem =
-    if crossSystem0 == null || crossSystem0 == args.localSystem
+    if crossSystem0 == null || crossSystem0 == localSystem0
     then localSystem
     else lib.systems.elaborate crossSystem0;
 
