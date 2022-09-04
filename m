From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] minetestWithMods: introduced factory for modded minetest.
Date: Sun, 04 Sep 2022 12:51:12 +0000
Message-ID: <189724.patch.0d6dfd251106@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/0d6dfd25110645a2f80d2bc7de1f0545c5ff8831
X-GitHub-Login: hllizi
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
index b5d25009d89c..a61f0c65472e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31878,6 +31878,14 @@ with pkgs;
 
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
