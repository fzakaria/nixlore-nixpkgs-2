From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] minetestWithMods: use lib.flip
Date: Thu, 06 Oct 2022 12:36:34 +0000
Message-ID: <194749.patch.c0b80bb030b2@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/c0b80bb030b20f5b67a331ffda8a80a811899882
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/minetest-with-mods.nix    |  4 +-
 .../minetest/mods/build-minetest-mod.nix      | 33 ----------
 pkgs/games/minetest/mods/default.nix          | 62 -------------------
 .../minetest/packages/build-minetest-mod.nix  | 33 ++++++++++
 pkgs/games/minetest/packages/default.nix      | 62 +++++++++++++++++++
 5 files changed, 96 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/games/minetest/mods/build-minetest-mod.nix
 delete mode 100644 pkgs/games/minetest/mods/default.nix
 create mode 100644 pkgs/games/minetest/packages/build-minetest-mod.nix
 create mode 100644 pkgs/games/minetest/packages/default.nix

diff --git a/pkgs/games/minetest/minetest-with-mods.nix b/pkgs/games/minetest/minetest-with-mods.nix
index 321ce9a41342..97e9bb8e5dba 100644
--- a/pkgs/games/minetest/minetest-with-mods.nix
+++ b/pkgs/games/minetest/minetest-with-mods.nix
@@ -1,7 +1,5 @@
 pkgs:
-let flip = f: a: b: (f b a);
-in
-flip (
+pkgs.lib.flip (
   modSelect:
 
   pkgs.makeOverridable
diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
deleted file mode 100644
index 657051482fbc..000000000000
--- a/pkgs/games/minetest/mods/build-minetest-mod.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{stdenv}:
-
-rec {
-  buildMinetestMod =
-    attrs@{
-      name ? "${attrs.pname}",
-      namePrefix ? "",
-      src,
-      unpackPhase ? "",
-      configurePhase ? "",
-      buildPhase ? "",
-      preInstall ? "",
-      postInstall ? "",
-      path ? ".",
-      addonInfo ? null,
-      ...
-    }:
-    stdenv.mkDerivation (attrs // {
-        name = namePrefix + name;
-        nativeBuildInputs = [];
-        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
-        installPhase = ''
-          runHook preInstall
-
-          target=$out/share/minetest/mods/${name}
-          mkdir -p $target
-          cp -r ${src}/* $target/
-
-          runHook postInstall
-          '';
-
-        });
-      }
diff --git a/pkgs/games/minetest/mods/default.nix b/pkgs/games/minetest/mods/default.nix
deleted file mode 100644
index a516d3ab5730..000000000000
--- a/pkgs/games/minetest/mods/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ pkgs ? import <nixpkgs> { } }:
-with pkgs;
-let buildMod = (import ./build-minetest-mod.nix { inherit stdenv; }).buildMinetestMod;
-in
-{
-
-  creaturaMod = buildMod {
-    pname = "creatura";
-    src = fetchTarball {
-      url = "https://github.com/ElCeejo/creatura/tarball/ce14c859249fa62d52fe54fcec297150ef159000";
-      sha256 = "1hxhgh5m0b0v2fv89z63ajgc48i41fv10p5il5zg43qjsqcbjlf6";
-    };
-  };
-
-  animaliaMod = buildMod {
-    pname = "animalia";
-    src = fetchFromGitHub {
-      owner = "ElCeejo";
-      repo = "animalia";
-      rev = "325dc1609ac2dc3b6d07dd4a2344380f9667c199";
-      sha256 = "0hpxws26bzx2d3vdi9555yv48lvbvyanq76jxpzrc6k5jvvhzqgp";
-    };
-  };
-
-  zombiesMod = buildMod {
-    pname = "zombies";
-    src = fetchGit {
-      url = "https://github.com/minetest-mods/zombies.git";
-      rev = "0e633a5b1c7174e73c57cb2cdd676470eab9d627";
-    };
-  };
-  cityscapeMod = buildMod {
-    pname = "cityscape";
-    src = fetchGit {
-      url = "https://github.com/duane-r/cityscape.git";
-      rev = "06009a08044bc93798ed388b44d65d1ce96a8e2f";
-    };
-  };
-  whitelistMod = buildMod {
-    pname = "whitelist";
-    src = fetchGit {
-      url = "https://github.com/ShadowNinja/whitelist.git";
-      rev = "041737f01989ccdfa200e5eaa78547fd4bf12f2d";
-    };
-  };
-
-  draconisMod = buildMod {
-    pname = "draconis";
-    src = fetchTarball {
-      url = "https://github.com/ElCeejo/draconis/tarball/dca26827e70171eb7a0e7c59058b52768daa0ef6";
-      sha256 = "0mlx0qib6qyana272wn43mwhgdgyakn1n7xjqbnm1gizzf8i101i";
-    };
-  };
-
-  wieldedLightMod = buildMod {
-    pname = "wielded_light";
-    src = fetchGit {
-      url = "https://github.com/minetest-mods/wielded_light.git";
-      rev = "b5236562af9772dff8522fe2bda5b5f738e81b88";
-    };
-  };
-}
diff --git a/pkgs/games/minetest/packages/build-minetest-mod.nix b/pkgs/games/minetest/packages/build-minetest-mod.nix
new file mode 100644
index 000000000000..657051482fbc
--- /dev/null
+++ b/pkgs/games/minetest/packages/build-minetest-mod.nix
@@ -0,0 +1,33 @@
+{stdenv}:
+
+rec {
+  buildMinetestMod =
+    attrs@{
+      name ? "${attrs.pname}",
+      namePrefix ? "",
+      src,
+      unpackPhase ? "",
+      configurePhase ? "",
+      buildPhase ? "",
+      preInstall ? "",
+      postInstall ? "",
+      path ? ".",
+      addonInfo ? null,
+      ...
+    }:
+    stdenv.mkDerivation (attrs // {
+        name = namePrefix + name;
+        nativeBuildInputs = [];
+        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
+        installPhase = ''
+          runHook preInstall
+
+          target=$out/share/minetest/mods/${name}
+          mkdir -p $target
+          cp -r ${src}/* $target/
+
+          runHook postInstall
+          '';
+
+        });
+      }
diff --git a/pkgs/games/minetest/packages/default.nix b/pkgs/games/minetest/packages/default.nix
new file mode 100644
index 000000000000..a516d3ab5730
--- /dev/null
+++ b/pkgs/games/minetest/packages/default.nix
@@ -0,0 +1,62 @@
+{ pkgs ? import <nixpkgs> { } }:
+with pkgs;
+let buildMod = (import ./build-minetest-mod.nix { inherit stdenv; }).buildMinetestMod;
+in
+{
+
+  creaturaMod = buildMod {
+    pname = "creatura";
+    src = fetchTarball {
+      url = "https://github.com/ElCeejo/creatura/tarball/ce14c859249fa62d52fe54fcec297150ef159000";
+      sha256 = "1hxhgh5m0b0v2fv89z63ajgc48i41fv10p5il5zg43qjsqcbjlf6";
+    };
+  };
+
+  animaliaMod = buildMod {
+    pname = "animalia";
+    src = fetchFromGitHub {
+      owner = "ElCeejo";
+      repo = "animalia";
+      rev = "325dc1609ac2dc3b6d07dd4a2344380f9667c199";
+      sha256 = "0hpxws26bzx2d3vdi9555yv48lvbvyanq76jxpzrc6k5jvvhzqgp";
+    };
+  };
+
+  zombiesMod = buildMod {
+    pname = "zombies";
+    src = fetchGit {
+      url = "https://github.com/minetest-mods/zombies.git";
+      rev = "0e633a5b1c7174e73c57cb2cdd676470eab9d627";
+    };
+  };
+  cityscapeMod = buildMod {
+    pname = "cityscape";
+    src = fetchGit {
+      url = "https://github.com/duane-r/cityscape.git";
+      rev = "06009a08044bc93798ed388b44d65d1ce96a8e2f";
+    };
+  };
+  whitelistMod = buildMod {
+    pname = "whitelist";
+    src = fetchGit {
+      url = "https://github.com/ShadowNinja/whitelist.git";
+      rev = "041737f01989ccdfa200e5eaa78547fd4bf12f2d";
+    };
+  };
+
+  draconisMod = buildMod {
+    pname = "draconis";
+    src = fetchTarball {
+      url = "https://github.com/ElCeejo/draconis/tarball/dca26827e70171eb7a0e7c59058b52768daa0ef6";
+      sha256 = "0mlx0qib6qyana272wn43mwhgdgyakn1n7xjqbnm1gizzf8i101i";
+    };
+  };
+
+  wieldedLightMod = buildMod {
+    pname = "wielded_light";
+    src = fetchGit {
+      url = "https://github.com/minetest-mods/wielded_light.git";
+      rev = "b5236562af9772dff8522fe2bda5b5f738e81b88";
+    };
+  };
+}
