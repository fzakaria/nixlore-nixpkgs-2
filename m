From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] minetest-mods: introduced mod-bundling packaged
Date: Sun, 04 Sep 2022 12:51:11 +0000
Message-ID: <189724.patch.518ee55e9a5e@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/518ee55e9a5e12dcdbca7ff255083ed20736b6d6
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minetest/mods/build-minetest-mod.nix      | 33 +++++++++
 pkgs/games/minetest/mods/default.nix          | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/games/minetest/mods/build-minetest-mod.nix
 create mode 100644 pkgs/games/minetest/mods/default.nix

diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
new file mode 100644
index 000000000000..691b93e6bde1
--- /dev/null
+++ b/pkgs/games/minetest/mods/build-minetest-mod.nix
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
diff --git a/pkgs/games/minetest/mods/default.nix b/pkgs/games/minetest/mods/default.nix
new file mode 100644
index 000000000000..1150133fcc4e
--- /dev/null
+++ b/pkgs/games/minetest/mods/default.nix
@@ -0,0 +1,70 @@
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
+  creaturesMod = buildMod {
+    pname = "creatures";
+    src = fetchGit {
+      url = "https://github.com/MirceaKitsune/minetest_mods_creatures.git";
+      rev = "adca784b964f28f7393669b3da71c99750099e7b";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 281b0fd328dd..b5d25009d89c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31876,6 +31876,8 @@ with pkgs;
   minetestclient = minetestclient_5;
   minetestserver = minetestserver_5;
 
+  minetest-mods = callPackage ../games/minetest/mods { };
+
   mnemosyne = callPackage ../games/mnemosyne {
     python = python3;
   };
