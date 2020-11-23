From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] support the null use-case
Date: Mon, 23 Nov 2020 13:07:34 +0000
Message-ID: <104667.patch.6449824f3754@nixpkgs.nixlore.dev>
In-Reply-To: <104667@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667/commits/6449824f3754878de6be1a555ad5ec2d9509236f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terraform-providers/update-provider       | 60 ++++++++++++-------
 1 file changed, 39 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index c92a0853f868..c5a1f42797e5 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -27,12 +27,14 @@ Options:
 
   * --force: Force the update even if the version matches.
   * --vendor: Switch from go package to go modules with vendor.
+  * --vendor-sha256 <sha256>: Override the SHA256 or "null".
 DOC
 }
 
 force=
 provider=
 vendor=
+vendorSha256=
 
 while [[ $# -gt 0 ]]; do
   case "$1" in
@@ -49,6 +51,11 @@ while [[ $# -gt 0 ]]; do
     vendor=1
     shift
     ;;
+  --vendor-sha256)
+    force=1
+    vendorSha256=$2
+    shift 2
+    ;;
   *)
     if [[ -n "$provider" ]]; then
       echo "ERROR: provider name was passed two times: '$provider' and '$1'"
@@ -76,7 +83,11 @@ read_attr() {
 
 # Usage: update_attr <key> <value>
 update_attr() {
-  jq -S ".$provider_name.\"$1\" = \"$2\"" providers.json | sponge providers.json
+  if [[ "$2" == "null" ]]; then
+    jq -S ".$provider_name.\"$1\" = null" providers.json | sponge providers.json
+  else
+    jq -S ".$provider_name.\"$1\" = \"$2\"" providers.json | sponge providers.json
+  fi
 }
 
 prefetch_github() {
@@ -112,7 +123,7 @@ update_attr "provider-source-address" "$source_address"
 registry_response=$(curl -s https://"${source_address/\///v1/providers/}")
 
 version="$(jq -r '.version' <<< "$registry_response")"
-if [[ "$old_version" = "$version" && "$force" != 1 ]]; then
+if [[ "$old_version" = "$version" && "$force" != 1 && -z "$vendorSha256" && "$old_vendor_sha256" != "$vendorSha256" ]]; then
   echo "$provider_name is already at version $version"
   exit
 fi
@@ -131,27 +142,34 @@ update_attr sha256 "$sha256"
 
 repo_root=$(git rev-parse --show-toplevel)
 
-if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then
-  echo "=== Calculating vendorSha256 ==="
-  update_attr vendorSha256 "0000000000000000000000000000000000000000000000000000000000000000"
-  # Hackish way to find out the desired sha256. First build, then extract the
-  # error message from the logs.
-  set +e
-  nix-build --no-out-link "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>vendor_log.txt
-  set -e
-  logs=$(< vendor_log.txt)
-  if ! [[ $logs =~ got:\ +([^\ ]+) ]]; then
-    echo "ERROR: could not find new hash in output:"
-    cat vendor_log.txt
+if [[ -z "$vendorSha256" ]]; then
+  if [[ "$old_vendor_sha256" == null ]]; then
+    vendorSha256=null
+  elif [[ -n "$old_vendor_sha256" || "$vendor" = 1 ]]; then
+    echo "=== Calculating vendorSha256 ==="
+    update_attr vendorSha256 "0000000000000000000000000000000000000000000000000000000000000000"
+    # Hackish way to find out the desired sha256. First build, then extract the
+    # error message from the logs.
+    set +e
+    nix-build --no-out-link "$repo_root" -A "terraform-providers.$provider_name.go-modules" 2>vendor_log.txt
+    set -e
+    logs=$(< vendor_log.txt)
+    if ! [[ $logs =~ got:\ +([^\ ]+) ]]; then
+      echo "ERROR: could not find new hash in output:"
+      cat vendor_log.txt
+      rm -f vendor_log.txt
+      exit 1
+    fi
     rm -f vendor_log.txt
-    exit 1
-  fi
-  rm -f vendor_log.txt
-  vendorSha256=${BASH_REMATCH[1]}
-  # Deal with nix unstable
-  if [[ $vendorSha256 = sha256-* ]]; then
-    vendorSha256=$(nix to-base32 "$vendorSha256")
+    vendorSha256=${BASH_REMATCH[1]}
+    # Deal with nix unstable
+    if [[ $vendorSha256 = sha256-* ]]; then
+      vendorSha256=$(nix to-base32 "$vendorSha256")
+    fi
   fi
+fi
+
+if [[ -n "$vendorSha256" ]]; then
   update_attr vendorSha256 "$vendorSha256"
 fi
 
