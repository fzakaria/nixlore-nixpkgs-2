From: "Robin Bate Boerop" <robin@engineml.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-docker: handle overrides correctly
Date: Mon, 03 Apr 2023 18:14:48 +0000
Message-ID: <224503.patch.824c9ac5c977@nixpkgs.nixlore.dev>
In-Reply-To: <224503@nixpkgs.nixlore.dev>
References: <224503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224503/commits/824c9ac5c977ed67c20b9fae7e16c50d124dd55c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, the `--os` and `--arch` switches are disregarded
for operations involving `skopeo inspect` invocations. This means that,
for example, one cannot fetch Linux images while on macOS.
---
 pkgs/build-support/docker/nix-prefetch-docker | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index 5798ab5984f1..f551d37cda96 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -38,7 +38,7 @@ get_image_digest(){
         imageTag="latest"
     fi
 
-    skopeo --insecure-policy --tmpdir=$TMPDIR inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
+    skopeo --override-os "${os}" --override-arch "${arch}" --insecure-policy --tmpdir=$TMPDIR inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
 }
 
 get_name() {
