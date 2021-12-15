From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers/scripts/test-configuration.nix: improve overlay call
Date: Wed, 15 Dec 2021 10:27:00 +0000
Message-ID: <150822.patch.eac2c813309b@nixpkgs.nixlore.dev>
In-Reply-To: <150822@nixpkgs.nixlore.dev>
References: <150822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150822/commits/eac2c813309b2907eac9af70b1d92b80b46d9aaa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configuration-nix.nix uses builtins.intersectAttrs to not any overrides
for packages not present in `super` (presumably for use outside of
nixpkgs?). To accomodate it, we pass an attribute set with every
attribute of haskellPackages, but set to `null` as `super`, and — while
we're at it — a fix point as `self`.
---
 .../scripts/haskell/test-configurations.nix   | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/maintainers/scripts/haskell/test-configurations.nix b/maintainers/scripts/haskell/test-configurations.nix
index 05f26f861473..12287896b50d 100644
--- a/maintainers/scripts/haskell/test-configurations.nix
+++ b/maintainers/scripts/haskell/test-configurations.nix
@@ -96,12 +96,22 @@ let
       "darwin" = defaultSets;
     }.${configName} or setsForVersion;
 
-  # evaluate a configuration and only return the attributes changed by it
+  # attribute set that has all the attributes of haskellPackages set to null
+  availableHaskellPackages = builtins.listToAttrs (
+    builtins.map (attr: lib.nameValuePair attr null) (
+      builtins.attrNames pkgs.haskellPackages
+    )
+  );
+
+  # evaluate a configuration and only return the attributes changed by it,
+  # pass availableHaskellPackages as super in case intersectAttrs is used
   overriddenAttrs = fileName: builtins.attrNames (
-    import (nixpkgsPath + "/pkgs/development/haskell-modules/${fileName}") {
-      haskellLib = pkgs.haskell.lib.compose;
-      inherit pkgs;
-    } {} {}
+    lib.fix (self:
+      import (nixpkgsPath + "/pkgs/development/haskell-modules/${fileName}") {
+        haskellLib = pkgs.haskell.lib.compose;
+        inherit pkgs;
+      } self availableHaskellPackages
+    )
   );
 
   # list of derivations that are affected by overrides in the given configuration
