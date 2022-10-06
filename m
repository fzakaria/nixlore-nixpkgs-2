From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] minetestWithMods: use override pattern
Date: Thu, 06 Oct 2022 12:36:27 +0000
Message-ID: <194749.patch.b485c8b4af52@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/b485c8b4af52bebf9d71f80e42e9cadc97113a00
X-GitHub-Login: fgaz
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
index 73badf14cad5..495b8f0b4482 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34030,11 +34030,12 @@ with pkgs;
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
