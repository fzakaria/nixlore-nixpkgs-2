From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/doc/manual: Set feature flag and explain minimalModules use
Date: Sun, 14 May 2023 22:11:26 +0000
Message-ID: <231940.patch.01df1f82d2d2@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/01df1f82d2d255a48e07ea290a197a2e0f579ec5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A feature flag warning was rightfully picked up by ofborg. This should
solve it, and hopefully help out the next person who tries to render
docs for an optional module.
---
 nixos/doc/manual/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 3cb8029031a5..c1e917f3787f 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -35,7 +35,12 @@ let
     };
   };
 
-  nixos-lib = import ../../lib { };
+  nixos-lib = import ../../lib { featureFlags = {
+    # We use a minimal module list to evaluate the docs of the extra modules.
+    # This is significantly faster than loading all the modules, and we can pull
+    # this off because we don't require any dependencies to be loaded.
+    minimalModules = { }; };
+  };
 
   cleanupLocations = opt: opt // {
         # Clean up declaration sites to not refer to the NixOS source tree.
@@ -85,6 +90,10 @@ let
         optionIdPrefix = throw "optionIdPrefix not set";
       }
   ) {
+    # NOTE: These don't have to be paths. If a module needs dependencies to be loaded
+    #       for doc rendering, do something like
+    #           newModule = { imports = [ ../../modules/new.nix ../../modules/dep.nix ]; }
+    #       or import it transitively.
     readOnlyPkgs = ../../modules/misc/nixpkgs/read-only.nix;
     noLegacyPkgs = ../../modules/misc/nixpkgs/no-legacy.nix;
   };
