From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Implement unit directory reading
Date: Fri, 20 Jan 2023 21:44:46 +0000
Message-ID: <211832.patch.b0b8993bbd04@nixpkgs.nixlore.dev>
In-Reply-To: <211832@nixpkgs.nixlore.dev>
References: <211832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211832/commits/b0b8993bbd049aa8a1b7643351582e0e2c4bc600
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e5412c409ed5..6902677b097f 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -8,7 +8,15 @@
    arguments. Normal users should not import this directly but instead
    import `pkgs/default.nix` or `default.nix`. */
 
-
+let
+  # Cache mapping from attributes to unit directories up here so it can get
+  # reused every time this file is called
+  unitDirs = builtins.foldl' (result: shard:
+    result // builtins.mapAttrs (name: type:
+      ../unit + "/${shard}/${name}/pkg-fun.nix"
+    ) (builtins.readDir (../unit + "/${shard}"))
+  ) {} (builtins.attrNames (builtins.readDir ../unit));
+in
 { ## Misc parameters kept the same for all stages
   ##
 
@@ -269,6 +277,9 @@ let
     });
   };
 
+
+  unitPackages = self: super: lib.mapAttrs (name: file: self.callPackage file {}) unitDirs;
+
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
@@ -277,6 +288,7 @@ let
     stdenvAdapters
     trivialBuilders
     splice
+    unitPackages
     allPackages
     otherPackageSets
     aliases
