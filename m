From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja: limit CPU load to $NIX_BUILD_CORES
Date: Wed, 25 Jan 2023 10:39:04 +0000
Message-ID: <212577.patch.380d86b4f100@nixpkgs.nixlore.dev>
In-Reply-To: <212577@nixpkgs.nixlore.dev>
References: <212577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212577/commits/380d86b4f1002ab9ccade740ce4f1153ad72eef5
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/ninja/setup-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
index ecaa8b88c1aa..7dce5cd7c7f5 100644
--- a/pkgs/development/tools/build-managers/ninja/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
@@ -10,6 +10,7 @@ ninjaBuildPhase() {
 
     local flagsArray=(
         -j$buildCores
+        -l$buildCores
         $ninjaFlags "${ninjaFlagsArray[@]}"
     )
 
@@ -39,6 +40,7 @@ ninjaCheckPhase() {
 
         local flagsArray=(
             -j$buildCores
+            -l$buildCores
             $ninjaFlags "${ninjaFlagsArray[@]}"
             $checkTarget
         )
