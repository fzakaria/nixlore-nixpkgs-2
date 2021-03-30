From: "Viktor Kronvall" <viktor.kronvall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dockerTools: preserve order of images in manifest
Date: Tue, 30 Mar 2021 07:23:24 +0000
Message-ID: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018/commits/b2aa1f9d7a4f5474ce53cd4ce697a8d1abecc32b
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 36e8f3ad2265..0e1aa179cab8 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -692,15 +692,24 @@ rec {
     } ''
     mkdir image inputs
     # Extract images
+    repos=()
+    manifests=()
     for item in $images; do
-      mkdir inputs/$(basename $item)
-      tar -I pigz -xf $item -C inputs/$(basename $item)
+      name=$(basename $item)
+      mkdir inputs/$name
+      tar -I pigz -xf $item -C inputs/$name
+      if [ -f inputs/$name/repositories ]; then
+        repos+=(inputs/$name/repositories)
+      fi
+      if [ -f inputs/$name/manifest.json ]; then
+        manifests+=(inputs/$name/manifest.json)
+      fi
     done
     # Copy all layers from input images to output image directory
     cp -R --no-clobber inputs/*/* image/
     # Merge repositories objects and manifests
-    jq -s add inputs/*/repositories > repositories
-    jq -s add inputs/*/manifest.json > manifest.json
+    jq -s add "''${repos[@]}" > repositories
+    jq -s add "''${manifests[@]}" > manifest.json
     # Replace output image repositories and manifest with merged versions
     mv repositories image/repositories
     mv manifest.json image/manifest.json
