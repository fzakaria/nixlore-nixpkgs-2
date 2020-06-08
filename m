From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] switch to a flat json format
Date: Mon, 08 Jun 2020 12:06:39 +0000
Message-ID: <89799.patch.2e0ecabd1b93@nixpkgs.nixlore.dev>
In-Reply-To: <89799@nixpkgs.nixlore.dev>
References: <89799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89799/commits/2e0ecabd1b9363640d7735cf5348768b74d9b706
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/mods.json      | 160 +++++++++++------------------
 pkgs/games/factorio/mods.nix       |  31 ++++--
 pkgs/games/factorio/update-mods.sh |   8 +-
 3 files changed, 86 insertions(+), 113 deletions(-)

diff --git a/pkgs/games/factorio/mods.json b/pkgs/games/factorio/mods.json
index a2678d4bce58..45a6162aeb35 100644
--- a/pkgs/games/factorio/mods.json
+++ b/pkgs/games/factorio/mods.json
@@ -2,11 +2,9 @@
   {
     "name": "bobassembly",
     "version": "0.18.5",
-    "src": {
-      "name": "bobassembly_0.18.5.zip",
-      "url": "https://mods.factorio.com//download/bobassembly/5ec96a30c15abe000ba19cdf",
-      "sha1": "py6papmqz360s871nvzv7d31adg6wy04"
-    },
+    "file_name": "bobassembly_0.18.5.zip",
+    "download_url": "/download/bobassembly/5ec96a30c15abe000ba19cdf",
+    "sha1": "py6papmqz360s871nvzv7d31adg6wy04",
     "deps": [
       "boblibrary"
     ],
@@ -17,11 +15,9 @@
   {
     "name": "bobclasses",
     "version": "0.18.8",
-    "src": {
-      "name": "bobclasses_0.18.8.zip",
-      "url": "https://mods.factorio.com//download/bobclasses/5edd6b3cfd6b7c000dcec7af",
-      "sha1": "1fyk9idbz4psgf1z15j91b37zc37f7kk"
-    },
+    "file_name": "bobclasses_0.18.8.zip",
+    "download_url": "/download/bobclasses/5edd6b3cfd6b7c000dcec7af",
+    "sha1": "1fyk9idbz4psgf1z15j91b37zc37f7kk",
     "deps": [
       "boblibrary"
     ],
@@ -32,22 +28,18 @@
   {
     "name": "bobconfig",
     "version": "0.14.0",
-    "src": {
-      "name": "bobconfig_0.14.0.zip",
-      "url": "https://mods.factorio.com//download/bobconfig/5a5f1ae6adcc441024d73e06",
-      "sha1": "k2icavmwws5pw62gs9gh6a3v3an3gkqs"
-    },
+    "file_name": "bobconfig_0.14.0.zip",
+    "download_url": "/download/bobconfig/5a5f1ae6adcc441024d73e06",
+    "sha1": "k2icavmwws5pw62gs9gh6a3v3an3gkqs",
     "deps": [],
     "optionalDeps": []
   },
   {
     "name": "bobelectronics",
     "version": "0.18.1",
-    "src": {
-      "name": "bobelectronics_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/bobelectronics/5e6aa8f2d1a668000ef958cf",
-      "sha1": "5dslfxfflb9lrxy5w8nknn99vmvprzad"
-    },
+    "file_name": "bobelectronics_0.18.1.zip",
+    "download_url": "/download/bobelectronics/5e6aa8f2d1a668000ef958cf",
+    "sha1": "5dslfxfflb9lrxy5w8nknn99vmvprzad",
     "deps": [
       "boblibrary"
     ],
@@ -58,22 +50,18 @@
   {
     "name": "bobenemies",
     "version": "0.18.5",
-    "src": {
-      "name": "bobenemies_0.18.5.zip",
-      "url": "https://mods.factorio.com//download/bobenemies/5ec96a4f552ff2000d1b7027",
-      "sha1": "05v0lcgmy23q15djhs651g4q4m60yc5k"
-    },
+    "file_name": "bobenemies_0.18.5.zip",
+    "download_url": "/download/bobenemies/5ec96a4f552ff2000d1b7027",
+    "sha1": "05v0lcgmy23q15djhs651g4q4m60yc5k",
     "deps": [],
     "optionalDeps": []
   },
   {
     "name": "bobequipment",
     "version": "0.18.1",
-    "src": {
-      "name": "bobequipment_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/bobequipment/5e6aa917d1a668000ef959b7",
-      "sha1": "f1nz3j4z6p4i2sr0fjpq3h21ri9bx54j"
-    },
+    "file_name": "bobequipment_0.18.1.zip",
+    "download_url": "/download/bobequipment/5e6aa917d1a668000ef959b7",
+    "sha1": "f1nz3j4z6p4i2sr0fjpq3h21ri9bx54j",
     "deps": [
       "boblibrary"
     ],
@@ -82,11 +70,9 @@
   {
     "name": "bobgreenhouse",
     "version": "0.18.1",
-    "src": {
-      "name": "bobgreenhouse_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/bobgreenhouse/5e98951a6bb914000bcc7c0c",
-      "sha1": "g3vsdr605hw2i2wrvzwb5lk9lrlynjrc"
-    },
+    "file_name": "bobgreenhouse_0.18.1.zip",
+    "download_url": "/download/bobgreenhouse/5e98951a6bb914000bcc7c0c",
+    "sha1": "g3vsdr605hw2i2wrvzwb5lk9lrlynjrc",
     "deps": [
       "boblibrary"
     ],
@@ -97,33 +83,27 @@
   {
     "name": "bobinserters",
     "version": "0.18.4",
-    "src": {
-      "name": "bobinserters_0.18.4.zip",
-      "url": "https://mods.factorio.com//download/bobinserters/5edd6b670c4233000c076243",
-      "sha1": "5al5j71cb2v0hyc7r8bldvqi8jbrkvzj"
-    },
+    "file_name": "bobinserters_0.18.4.zip",
+    "download_url": "/download/bobinserters/5edd6b670c4233000c076243",
+    "sha1": "5al5j71cb2v0hyc7r8bldvqi8jbrkvzj",
     "deps": [],
     "optionalDeps": []
   },
   {
     "name": "boblibrary",
     "version": "0.18.9",
-    "src": {
-      "name": "boblibrary_0.18.9.zip",
-      "url": "https://mods.factorio.com//download/boblibrary/5e9daef69e85eb000cee2549",
-      "sha1": "sgzjq2kp96qckwmy26f4mh0zs884702f"
-    },
+    "file_name": "boblibrary_0.18.9.zip",
+    "download_url": "/download/boblibrary/5e9daef69e85eb000cee2549",
+    "sha1": "sgzjq2kp96qckwmy26f4mh0zs884702f",
     "deps": [],
     "optionalDeps": []
   },
   {
     "name": "boblogistics",
     "version": "0.18.9",
-    "src": {
-      "name": "boblogistics_0.18.9.zip",
-      "url": "https://mods.factorio.com//download/boblogistics/5eaaf2fe89f712000c87bcdb",
-      "sha1": "9n2m6jmyjq2dhi6c3n12c59l4q1gcxj6"
-    },
+    "file_name": "boblogistics_0.18.9.zip",
+    "download_url": "/download/boblogistics/5eaaf2fe89f712000c87bcdb",
+    "sha1": "9n2m6jmyjq2dhi6c3n12c59l4q1gcxj6",
     "deps": [
       "boblibrary"
     ],
@@ -135,11 +115,9 @@
   {
     "name": "bobmining",
     "version": "0.18.1",
-    "src": {
-      "name": "bobmining_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/bobmining/5e6aa97bd1a668000d4baea5",
-      "sha1": "nvafswxyzhllz2vhkd52d2gyg04nwi5r"
-    },
+    "file_name": "bobmining_0.18.1.zip",
+    "download_url": "/download/bobmining/5e6aa97bd1a668000d4baea5",
+    "sha1": "nvafswxyzhllz2vhkd52d2gyg04nwi5r",
     "deps": [
       "boblibrary"
     ],
@@ -151,11 +129,9 @@
   {
     "name": "bobmodules",
     "version": "0.18.3",
-    "src": {
-      "name": "bobmodules_0.18.3.zip",
-      "url": "https://mods.factorio.com//download/bobmodules/5ec96a713cf12a000e056513",
-      "sha1": "9dn8y3s9n03jgfjrw2nvqrflik89b1h4"
-    },
+    "file_name": "bobmodules_0.18.3.zip",
+    "download_url": "/download/bobmodules/5ec96a713cf12a000e056513",
+    "sha1": "9dn8y3s9n03jgfjrw2nvqrflik89b1h4",
     "deps": [
       "boblibrary"
     ],
@@ -168,11 +144,9 @@
   {
     "name": "bobores",
     "version": "0.18.3",
-    "src": {
-      "name": "bobores_0.18.3.zip",
-      "url": "https://mods.factorio.com//download/bobores/5ec96a823cf12a000b34fcb0",
-      "sha1": "dp8lsh6arkl7wysvkygwiycv2sajr4jc"
-    },
+    "file_name": "bobores_0.18.3.zip",
+    "download_url": "/download/bobores/5ec96a823cf12a000b34fcb0",
+    "sha1": "dp8lsh6arkl7wysvkygwiycv2sajr4jc",
     "deps": [
       "boblibrary"
     ],
@@ -181,11 +155,9 @@
   {
     "name": "bobplates",
     "version": "0.18.8",
-    "src": {
-      "name": "bobplates_0.18.8.zip",
-      "url": "https://mods.factorio.com//download/bobplates/5ec96a9bc15abe000c94659e",
-      "sha1": "vyh086cfp6igiiq8a5nx0jnmgc434j5p"
-    },
+    "file_name": "bobplates_0.18.8.zip",
+    "download_url": "/download/bobplates/5ec96a9bc15abe000c94659e",
+    "sha1": "vyh086cfp6igiiq8a5nx0jnmgc434j5p",
     "deps": [
       "boblibrary"
     ],
@@ -197,11 +169,9 @@
   {
     "name": "bobpower",
     "version": "0.18.6",
-    "src": {
-      "name": "bobpower_0.18.6.zip",
-      "url": "https://mods.factorio.com//download/bobpower/5ec96ab3552ff2000b2edbfc",
-      "sha1": "gh6sxlhl9d0l8iq867a44lbnga2blsix"
-    },
+    "file_name": "bobpower_0.18.6.zip",
+    "download_url": "/download/bobpower/5ec96ab3552ff2000b2edbfc",
+    "sha1": "gh6sxlhl9d0l8iq867a44lbnga2blsix",
     "deps": [
       "boblibrary"
     ],
@@ -212,11 +182,9 @@
   {
     "name": "bobrevamp",
     "version": "0.18.5",
-    "src": {
-      "name": "bobrevamp_0.18.5.zip",
-      "url": "https://mods.factorio.com//download/bobrevamp/5ec96ac7552ff2000e291dea",
-      "sha1": "yvkfxwqvcc2lfns9h4dzhmfdx3h5cycq"
-    },
+    "file_name": "bobrevamp_0.18.5.zip",
+    "download_url": "/download/bobrevamp/5ec96ac7552ff2000e291dea",
+    "sha1": "yvkfxwqvcc2lfns9h4dzhmfdx3h5cycq",
     "deps": [
       "boblibrary"
     ],
@@ -227,11 +195,9 @@
   {
     "name": "bobtech",
     "version": "0.18.3",
-    "src": {
-      "name": "bobtech_0.18.3.zip",
-      "url": "https://mods.factorio.com//download/bobtech/5e78fa88936116000e23eea5",
-      "sha1": "f64qsxcw4l97wyscv4xww1pmwga95l3y"
-    },
+    "file_name": "bobtech_0.18.3.zip",
+    "download_url": "/download/bobtech/5e78fa88936116000e23eea5",
+    "sha1": "f64qsxcw4l97wyscv4xww1pmwga95l3y",
     "deps": [
       "boblibrary"
     ],
@@ -243,11 +209,9 @@
   {
     "name": "bobvehicleequipment",
     "version": "0.18.1",
-    "src": {
-      "name": "bobvehicleequipment_0.18.1.zip",
-      "url": "https://mods.factorio.com//download/bobvehicleequipment/5e6aaa26d1a668000ef977d3",
-      "sha1": "5fv8135j2jrxv61m24akil2daxgqp7wj"
-    },
+    "file_name": "bobvehicleequipment_0.18.1.zip",
+    "download_url": "/download/bobvehicleequipment/5e6aaa26d1a668000ef977d3",
+    "sha1": "5fv8135j2jrxv61m24akil2daxgqp7wj",
     "deps": [
       "boblibrary"
     ],
@@ -259,11 +223,9 @@
   {
     "name": "bobwarfare",
     "version": "0.18.6",
-    "src": {
-      "name": "bobwarfare_0.18.6.zip",
-      "url": "https://mods.factorio.com//download/bobwarfare/5ec96addc15abe000d64428c",
-      "sha1": "3f0xlni5y1hwmgxx2zinqzpg33h02wgx"
-    },
+    "file_name": "bobwarfare_0.18.6.zip",
+    "download_url": "/download/bobwarfare/5ec96addc15abe000d64428c",
+    "sha1": "3f0xlni5y1hwmgxx2zinqzpg33h02wgx",
     "deps": [
       "boblibrary"
     ],
@@ -275,11 +237,9 @@
   {
     "name": "clock",
     "version": "0.18.2",
-    "src": {
-      "name": "clock_0.18.2.zip",
-      "url": "https://mods.factorio.com//download/clock/5ede20bca9868c003ce1c8a3",
-      "sha1": "gsxbn06ly8hfa9w29qbaxnc0ln48jlka"
-    },
+    "file_name": "clock_0.18.2.zip",
+    "download_url": "/download/clock/5ede20bca9868c003ce1c8a3",
+    "sha1": "gsxbn06ly8hfa9w29qbaxnc0ln48jlka",
     "deps": [],
     "optionalDeps": []
   }
diff --git a/pkgs/games/factorio/mods.nix b/pkgs/games/factorio/mods.nix
index 469a2b58b927..3a3d279432ef 100644
--- a/pkgs/games/factorio/mods.nix
+++ b/pkgs/games/factorio/mods.nix
@@ -10,18 +10,29 @@ with stdenv.lib;
 let
   modDrv = factorio-utils.modDrv { inherit allRecommendedMods allOptionalMods; };
 
+  mkSrc = let
+    baseUrl = "https://mods.factorio.com/";
+  in
+    v: {
+      name = v.file_name;
+      url = baseUrl + v.download_url;
+      inherit (v) sha1;
+    };
+
   mods = listToAttrs (
     map
-      (v: {
-        inherit (v) name;
-        value = modDrv {
-          name = "${v.name}-${v.version}";
-          src = factorio-utils.fetchurlWithAuth (v.src // { inherit username token; });
-          deps = map (dep: mods."${dep}") v.deps;
-          optionalDeps = map (dep: mods."${dep}") v.optionalDeps;
-          # TODO: Add recommendedDeps
-        };
-      })
+      (
+        v: {
+          inherit (v) name;
+          value = modDrv {
+            name = "${v.name}-${v.version}";
+            src = factorio-utils.fetchurlWithAuth ({ inherit username token; } // mkSrc v);
+            deps = map (dep: mods."${dep}") v.deps;
+            optionalDeps = map (dep: mods."${dep}") v.optionalDeps;
+            # TODO: Add recommendedDeps
+          };
+        }
+      )
       (fromJSON (readFile ./mods.json))
   );
 
diff --git a/pkgs/games/factorio/update-mods.sh b/pkgs/games/factorio/update-mods.sh
index 88e099861893..ce5e0131130a 100755
--- a/pkgs/games/factorio/update-mods.sh
+++ b/pkgs/games/factorio/update-mods.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
+#! nix-shell -i bash -p jq nix coreutils curl
 set -eu -o pipefail
 
 # TODO:
@@ -9,7 +9,7 @@ base_url="https://mods.factorio.com/"
 
 echo "Updating mods."
 
-cat mods.json | jq -r '.[].name' | sort | while read name; do
+cat mods.json | jq -r '.[].name' | sort -u | while read name; do
     mod_json="$(curl -s https://mods.factorio.com/api/mods/${name}/full)"
     version="$(jq -r '.releases[] | .version' <<< "$mod_json" | sort -V | tail -n1)"
     echo "$name $version" 1>&2
@@ -24,7 +24,9 @@ cat mods.json | jq -r '.[].name' | sort | while read name; do
     jq "{
         name: \"$name\",
         version,
-        src: ({name: .file_name, url: (\"$base_url\" + .download_url), sha1: \"$sha1\"}),
+        file_name,
+        download_url,
+        sha1: \"$sha1\",
         deps: $deps,
         optionalDeps: $optionalDeps
     }" <<< "$release_json"
