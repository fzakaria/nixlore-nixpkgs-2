From: "tekeri" <47343275+tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: add zfsPatches attribute
Date: Sun, 15 Aug 2021 07:18:09 +0000
Message-ID: <134118.patch.0592635de81b@nixpkgs.nixlore.dev>
In-Reply-To: <134118@nixpkgs.nixlore.dev>
References: <134118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134118/commits/0592635de81bfef45e73f52f2ba95dd1bb04e71f
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 3 ++-
 pkgs/top-level/all-packages.nix        | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 517e6036e780..b15ef366806d 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -14,6 +14,7 @@
 # Kernel dependencies
 , kernel ? null
 , enablePython ? true
+, zfsPatches ? []
 
 # for determining the latest compatible linuxPackages
 , linuxPackages_5_13
@@ -28,7 +29,7 @@ let
 
   common = { version
     , sha256
-    , extraPatches ? []
+    , extraPatches ? zfsPatches
     , rev ? "zfs-${version}"
     , isUnstable ? false
     , latestCompatibleLinuxPackages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e7251eff329..f5d044fd39bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21472,7 +21472,7 @@ with pkgs;
 
     inherit (callPackages ../os-specific/linux/zfs {
         configFile = "kernel";
-        inherit kernel;
+        inherit kernel zfsPatches;
       }) zfsStable zfsUnstable;
     zfs = zfsStable;
 
@@ -22261,6 +22261,7 @@ with pkgs;
   }) zfsStable zfsUnstable;
 
   zfs = zfsStable;
+  zfsPatches = [ ];
 
   ### DATA
 
