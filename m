From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Mon, 05 Dec 2022 19:52:51 +0000
Message-ID: <204675.patch.e7c59e5bebb9@nixpkgs.nixlore.dev>
In-Reply-To: <204675@nixpkgs.nixlore.dev>
References: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675/commits/e7c59e5bebb99e74e4a8e1d347096d71fd44e6d8
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emanote/default.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/emanote/default.nix

diff --git a/pkgs/applications/misc/emanote/default.nix b/pkgs/applications/misc/emanote/default.nix
new file mode 100644
index 000000000000..da387b5062c1
--- /dev/null
+++ b/pkgs/applications/misc/emanote/default.nix
@@ -0,0 +1,11 @@
+{ lib, haskellPackages, haskell, removeReferencesTo}:
+
+let
+  static = haskell.lib.compose.justStaticExecutables haskellPackages.emanote;
+in
+  (haskell.lib.overrideCabal static (drv: {
+    buildTools = (drv.buildTools or []) ++ [ removeReferencesTo ];
+  })).overrideAttrs (drv: rec {
+    disallowedReferences = [ haskellPackages.pandoc haskellPackages.pandoc-types haskellPackages.warp];
+    postInstall = lib.concatStrings (map (e: "remove-references-to -t ${e} $out/bin/emanote\n") disallowedReferences);
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8825c82a6480..1ff55156086a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18909,7 +18909,7 @@ with pkgs;
 
   elfio = callPackage ../development/libraries/elfio { };
 
-  emanote = haskell.lib.compose.justStaticExecutables haskellPackages.emanote;
+  emanote = callPackage ../applications/misc/emanote { };
 
   enchant1 = callPackage ../development/libraries/enchant/1.x.nix { };
 
