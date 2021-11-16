From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] libretro.play: fix build
Date: Tue, 16 Nov 2021 20:11:19 +0000
Message-ID: <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
In-Reply-To: <146295@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295/commits/1bf3720f78f06c7a7db90bce5fd2c4774ced8ddd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix   | 1 -
 pkgs/misc/emulators/retroarch/hashes.json | 6 +++---
 pkgs/misc/emulators/retroarch/update.py   | 6 ++----
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index 8880ef46798c..c7b94e29589a 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -612,7 +612,6 @@ in
     makefile = "Makefile";
     cmakeFlags = [ "-DBUILD_PLAY=OFF -DBUILD_LIBRETRO_CORE=ON" ];
     postBuild = "mv Source/ui_libretro/play_libretro${stdenv.hostPlatform.extensions.sharedLibrary} play_libretro${stdenv.hostPlatform.extensions.sharedLibrary}";
-    broken = true; # since 2021-01-03
   };
 
   ppsspp = mkLibRetroCore {
diff --git a/pkgs/misc/emulators/retroarch/hashes.json b/pkgs/misc/emulators/retroarch/hashes.json
index 541881c9ed0e..a849a37bfab4 100644
--- a/pkgs/misc/emulators/retroarch/hashes.json
+++ b/pkgs/misc/emulators/retroarch/hashes.json
@@ -357,10 +357,10 @@
         "fetchSubmodules": true
     },
     "play": {
-        "owner": "libretro",
+        "owner": "jpd002",
         "repo": "Play-",
-        "rev": "884ae3b96c631f235cd18b2643d1f318fa6951fb",
-        "sha256": "zK1GRt3Rp9DsGmr0EvRfI/F1FzHc/afjFsATKIGYN1U=",
+        "rev": "b8e16159734c2068db0f2f12b11bc16ef55058ce",
+        "sha256": "qjp1rEjmDAAB2wXITA3lAS+ERJuZinoneJToYiYRi/w=",
         "fetchSubmodules": true
     },
     "ppsspp": {
diff --git a/pkgs/misc/emulators/retroarch/update.py b/pkgs/misc/emulators/retroarch/update.py
index f560420c38bf..db43db13575f 100755
--- a/pkgs/misc/emulators/retroarch/update.py
+++ b/pkgs/misc/emulators/retroarch/update.py
@@ -61,7 +61,7 @@ CORES = {
     "parallel-n64": {"repo": "parallel-n64"},
     "pcsx_rearmed": {"repo": "pcsx_rearmed"},
     "picodrive": {"repo": "picodrive", "fetch_submodules": True},
-    "play": {"repo": "Play-", "fetch_submodules": True},
+    "play": {"repo": "Play-", "owner": "jpd002", "fetch_submodules": True},
     "ppsspp": {"repo": "ppsspp", "owner": "hrydgard", "fetch_submodules": True},
     "prboom": {"repo": "libretro-prboom"},
     "prosystem": {"repo": "prosystem-libretro"},
@@ -116,9 +116,7 @@ def get_repo_hashes():
     repo_hashes = {}
 
     for core, repo in CORES.items():
-        info(
-            f"Getting repo hash for '{core}'...",
-        )
+        info(f"Getting repo hash for '{core}'...")
         repo_hashes[core] = get_repo_hash(**repo)
 
     return repo_hashes
