From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] address comment
Date: Mon, 23 Nov 2020 13:07:33 +0000
Message-ID: <104667.patch.32c38e292a81@nixpkgs.nixlore.dev>
In-Reply-To: <104667@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667/commits/32c38e292a81a59d1d793177ac65f4ac74892152
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/104667#discussion_r529788569
---
 .../cluster/terraform-providers/update-provider     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index b366c5e40fb5..c92a0853f868 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -132,13 +132,21 @@ update_attr sha256 "$sha256"
 repo_root=$(git rev-parse --show-toplevel)
 
 if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then
+  echo "=== Calculating vendorSha256 ==="
   update_attr vendorSha256 "0000000000000000000000000000000000000000000000000000000000000000"
   # Hackish way to find out the desired sha256. First build, then extract the
   # error message from the logs.
   set +e
-  logs=$(nix-build "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>&1)
+  nix-build --no-out-link "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>vendor_log.txt
   set -e
-  [[ $logs =~ got:\ +([^\ ]+) ]]
+  logs=$(< vendor_log.txt)
+  if ! [[ $logs =~ got:\ +([^\ ]+) ]]; then
+    echo "ERROR: could not find new hash in output:"
+    cat vendor_log.txt
+    rm -f vendor_log.txt
+    exit 1
+  fi
+  rm -f vendor_log.txt
   vendorSha256=${BASH_REMATCH[1]}
   # Deal with nix unstable
   if [[ $vendorSha256 = sha256-* ]]; then
@@ -148,4 +156,5 @@ if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then
 fi
 
 # Check that the provider builds
+echo "=== Building terraform-providers.$provider_name ==="
 nix-build "$repo_root" -A "terraform-providers.$provider_name"
