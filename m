From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] minetestWithMods: introduced factory for modded minetest.
Date: Thu, 06 Oct 2022 12:36:26 +0000
Message-ID: <194749.patch.11f24e7d8087@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/11f24e7d808731c2cecba613bb22dcf239e01c51
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/minetest-with-mods.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  8 +++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/games/minetest/minetest-with-mods.nix

diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
new file mode 100644
index 000000000000..36e237643e1c
--- /dev/null
+++ b/pkgs/games/minetest/minetest-with-mods.nix
@@ -0,0 +1,28 @@
+{ symlinkJoin
+, makeWrapper
+, minetest-mods
+, minetest
+}:
+
+{
+  minetestPackage ? minetest,
+  modSelect
+}:
+
+let
+  mods = modSelect minetest-mods;
+  modPaths = builtins.concatStringsSep
+    ":"
+    (map (mod: "${mod}/share/minetest/mods") mods);
+in
+symlinkJoin {
+  name = "minetest-with-mods";
+  buildInputs = [ makeWrapper ];
+  paths = [
+    minetestPackage
+  ] ++ mods;
+  postBuild = ''
+    wrapProgram $out/bin/minetest \
+      --set MINETEST_MOD_PATH ${modPaths}
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4592da29730..73badf14cad5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34029,6 +34029,14 @@ with pkgs;
 
   minetest-mods = callPackage ../games/minetest/mods { };
 
+  minetestWithMods = import ../games/minetest/minetest-with-mods.nix 
+                                {
+                                    inherit symlinkJoin;
+                                    inherit makeWrapper;
+                                    inherit minetest-mods;
+                                    inherit (pkgs) minetest;
+                                  };
+
   mnemosyne = callPackage ../games/mnemosyne {
     python = python3;
   };
