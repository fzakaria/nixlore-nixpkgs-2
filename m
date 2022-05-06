From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add forSystems
Date: Fri, 06 May 2022 21:11:14 +0000
Message-ID: <171864.patch.9fb363623b32@nixpkgs.nixlore.dev>
In-Reply-To: <171864@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864/commits/9fb363623b3290a463497a1de4c5e53ba976cf3b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Justin Restivo <justin@restivo.me>
---
 lib/default.nix |  2 +-
 lib/flakes.nix  | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 22eb5440c282..73a5c07e529a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -62,7 +62,7 @@ let
     # linux kernel configuration
     kernel = callLibs ./kernel.nix;
 
-    inherit (self.flakes) callLocklessFlake;
+    inherit (self.flakes) callLocklessFlake forSystems;
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
       hasAttr head isAttrs isBool isInt isList isString length
diff --git a/lib/flakes.nix b/lib/flakes.nix
index 4dc027b6c9b3..379e53f48b3e 100644
--- a/lib/flakes.nix
+++ b/lib/flakes.nix
@@ -19,4 +19,24 @@ rec {
     in
     self;
 
+  /* Generates an attrset for the given list of system strings and instantiates
+    nixpkgs from a given flake. The system architecture string for each set is
+    available via the 'system' argument. The instantiated nixpkgs set is available
+    via the 'pkgs' argument.
+
+    Type: forSystems :: [String] -> Flake -> ( String -> AttrSet -> t ) -> AttrSet
+
+    Example:
+      nixpkgs.lib.forSystems
+        [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
+        (builtins.getFlake "github:nixos/nixpkgs")
+        (system: pkgs: { x = pkgs.hello; })
+
+      The example will return:
+        { aarch64-darwin = { ... }; aarcH64-linux = { ... }; x86_64-darwin = { ... }; x86_64-linux = { ... }; }
+  */
+  legacyPackagesForSystems = systems: flake: f:
+    lib.genAttrs systems
+    (system: f system flake.legacyPackages.${system});
+
 }
