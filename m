From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nix-prefetch-docker: fix cross-platform use
Date: Mon, 13 Feb 2023 17:12:29 +0000
Message-ID: <216188.patch.99043368725c@nixpkgs.nixlore.dev>
In-Reply-To: <216188@nixpkgs.nixlore.dev>
References: <216188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216188/commits/99043368725c73e557d434ab8441a4733db944a4
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-docker failed to run when the target Docker image didn't
exist for the host platform, regardless of the target platform specified
for the image.

> $ nix-prefetch-docker --json pihole/pihole 2023.02.01
> FATA[0001] Error parsing manifest for image: choosing image instance: no image found in manifest list for architecture amd64, variant "", OS darwin

The failure occurred because some calls to the skopeo CLI didn't specify
the target OS and architecture. This change fixes the problem by
wrapping every call to skopeo.
---
 pkgs/build-support/docker/nix-prefetch-docker | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
index 5798ab5984f1..b8962f52ff4b 100755
--- a/pkgs/build-support/docker/nix-prefetch-docker
+++ b/pkgs/build-support/docker/nix-prefetch-docker
@@ -30,6 +30,10 @@ Options:
     exit 1
 }
 
+skopeo(){
+    command skopeo --insecure-policy --tmpdir "$TMPDIR" --override-os "$os" --override-arch "$arch" "$@"
+}
+
 get_image_digest(){
     local imageName=$1
     local imageTag=$2
@@ -38,7 +42,7 @@ get_image_digest(){
         imageTag="latest"
     fi
 
-    skopeo --insecure-policy --tmpdir=$TMPDIR inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
+    skopeo inspect "docker://$imageName:$imageTag" | jq '.Digest' -r
 }
 
 get_name() {
@@ -127,9 +131,9 @@ trap "rm -rf \"$tmpPath\"" EXIT
 tmpFile="$tmpPath/$(get_name $finalImageName $finalImageTag)"
 
 if test -z "$QUIET"; then
-    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" >&2
+    skopeo copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" >&2
 else
-    skopeo --insecure-policy --tmpdir=$TMPDIR --override-os ${os} --override-arch ${arch} copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" > /dev/null
+    skopeo copy "$sourceUrl" "docker-archive://$tmpFile:$finalImageName:$finalImageTag" > /dev/null
 fi
 
 # Compute the hash.
