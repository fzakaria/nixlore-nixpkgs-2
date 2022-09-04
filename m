From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] minetestWithMods: use override pattern
Date: Sun, 04 Sep 2022 12:51:13 +0000
Message-ID: <189724.patch.0f9cea8a3649@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/0f9cea8a3649cc189a9f69b39cf47f385cb01df8
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/minetest-with-mods.nix | 57 ++++++++++++----------
 pkgs/top-level/all-packages.nix            |  3 +-
 2 files changed, 33 insertions(+), 27 deletions(-)

diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
index 36e237643e1c..ef44be11a2c9 100644
--- a/pkgs/games/minetest/minetest-with-mods.nix
+++ b/pkgs/games/minetest/minetest-with-mods.nix
@@ -1,28 +1,33 @@
-{ symlinkJoin
-, makeWrapper
-, minetest-mods
-, minetest
-}:
+pkgs:
+let flip = f: a: b: (f b a);
+in
+flip (
+  modSelect:
 
-{
-  minetestPackage ? minetest,
-  modSelect
-}:
+  pkgs.makeOverridable
+    (
+      { symlinkJoin
+      , makeWrapper
+      , minetest-mods
+      , minetest
+      }:
 
-let
-  mods = modSelect minetest-mods;
-  modPaths = builtins.concatStringsSep
-    ":"
-    (map (mod: "${mod}/share/minetest/mods") mods);
-in
-symlinkJoin {
-  name = "minetest-with-mods";
-  buildInputs = [ makeWrapper ];
-  paths = [
-    minetestPackage
-  ] ++ mods;
-  postBuild = ''
-    wrapProgram $out/bin/minetest \
-      --set MINETEST_MOD_PATH ${modPaths}
-  '';
-}
+      let
+        mods = modSelect minetest-mods;
+        modPaths = builtins.concatStringsSep
+          ":"
+          (map (mod: "${mod}/share/minetest/mods") mods);
+      in
+      symlinkJoin {
+        name = "minetest-with-mods";
+        buildInputs = [ makeWrapper ];
+        paths = [
+          minetest
+        ] ++ mods;
+        postBuild = ''
+          wrapProgram $out/bin/minetest \
+            --set MINETEST_MOD_PATH ${modPaths}
+        '';
+      }
+    )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a61f0c65472e..39ae2e16c776 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31879,11 +31879,12 @@ with pkgs;
   minetest-mods = callPackage ../games/minetest/mods { };
 
   minetestWithMods = import ../games/minetest/minetest-with-mods.nix 
+                                pkgs
                                 {
                                     inherit symlinkJoin;
                                     inherit makeWrapper;
                                     inherit minetest-mods;
-                                    inherit (pkgs) minetest;
+                                    inherit minetest;
                                   };
 
   mnemosyne = callPackage ../games/mnemosyne {
