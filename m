From: "Timothy Stott" <stott.timothy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update script wip
Date: Mon, 23 Nov 2020 18:11:20 +0000
Message-ID: <104696.patch.4d39016e82a9@nixpkgs.nixlore.dev>
In-Reply-To: <104696@nixpkgs.nixlore.dev>
References: <104696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104696/commits/4d39016e82a9d1fa91ba0405dea9cb91a0b868a5
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terraform-providers/update-provider       | 92 ++++++++++++++-----
 1 file changed, 70 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index c7094e1c77e4..171e199a81cb 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -2,16 +2,30 @@
 #! nix-shell -i bash -p coreutils curl jq
 # shellcheck shell=bash
 #
-# Update a terraform provider to the latest version advertised at
-# the provider source address.
+# Update a terraform provider to the latest version advertised at the provider source address.
+#
+# When the provider data has the vendorSha256 the Go module is built to extract the updated vendorSha256.
 set -euo pipefail
 
+puts() {
+  local blue="\e[34m"
+  local default="\e[39m"
+  local timestamp
+  timestamp=$(date +%FT%T.%3NZ)
+  echo -e "${blue}${timestamp} $1${default}" 1>&2
+}
+
 USAGE=$(cat<<DOC
 Specify the terraform provider name to update.
 
 Example:
-To update nixpkgs.terraform-providers.aws run:
-./update-provider aws
+
+To update the aws provider run (from nixpkgs root):
+./pkgs/applications/networking/cluster/terraform-providers/update-provider aws
+
+OR
+
+nix-shell maintainers/scripts/update.nix --argstr path terraform-providers.aws
 DOC
 )
 
@@ -23,20 +37,26 @@ if [ -z "$provider_name" ]; then
   exit 1
 fi
 
-provider_source_address="$(jq -r ".$provider_name.\"provider-source-address\"" providers.json)"
+dirname="$(dirname "$0")"
+
+provider_data="$(jq -r ".\"$provider_name\"" "$dirname/providers.json")"
+provider_source_address="$(jq -r ".\"provider-source-address\"" <<< "$provider_data")"
 
 if [ "$provider_source_address" == "null" ]; then
   echo "No provider source address specified with provider: $provider_name"
   exit 1
 fi
 
-# The provider source address (used inside Terraform `required_providers` block) is
+# The provider source address (used inside Terraform's `required_providers` block) is
 # used to compute the registry API endpoint
 #
 # registry.terraform.io/hashicorp/aws (provider source address)
 # registry.terraform.io/providers/hashicorp/aws (provider URL for the website)
 # registry.terraform.io/v1/providers/hashicorp/aws (provider URL for the JSON API)
-registry_response=$(curl -s https://"${provider_source_address/\///v1/providers/}")
+provider_registry_url="https://${provider_source_address/\///v1/providers/}"
+
+puts "fetching provider metadata from registry: $provider_registry_url"
+registry_response=$(curl -s "$provider_registry_url")
 
 prefetch_github() {
   # of a given owner, repo and rev, fetch the tarball and return the output of
@@ -53,25 +73,53 @@ org="$(echo "$provider_source_url" | cut -d '/' -f 4)"
 repo="$(echo "$provider_source_url" | cut -d '/' -f 5)"
 rev="$(jq -r '.tag' <<< "$registry_response")"
 
+puts "fetching provider source at: $provider_source_url"
 sha256=$(prefetch_github "$org" "$repo" "$rev")
-
 version="$(jq -r '.version' <<< "$registry_response")"
 
-updated_provider="$(mktemp)"
-cat <<EOF >> "$updated_provider"
+update_provider() {
+  local original_provider_list
+  original_provider_list="$(cat "$dirname/providers.json")"
+
+  jq --sort-keys \
+    --argjson original "$original_provider_list" \
+    --argjson updated "$1" \
+    --arg provider_name "$provider_name" \
+    --slurp -n '$original * { ($provider_name): $updated }' \
+    > "$dirname/providers.json"
+}
+
+update_provider "$(cat <<EOS
 {
-  "$provider_name": {
-    "owner": "$org",
-    "repo": "$repo",
-    "rev": "$rev",
-    "sha256": "$sha256",
-    "version": "$version",
-    "provider-source-address": "$provider_source_address"
-  }
+  "owner": "$org",
+  "repo": "$repo",
+  "rev": "$rev",
+  "sha256": "$sha256",
+  "version": "$version"
 }
-EOF
+EOS
+)"
+
+if [ "$(jq -r '. | keys | index("vendorSha256")' <<< "$provider_data")" != "null" ]; then
+  puts "provider is Go module will build to compute vendorSha256"
+
+  if [ "$(jq -r '.vendorSha256' <<< "$provider_data")" = "null" ]; then
+
+    update_provider '{ "vendorSha256": null }'
+  else
+    update_provider '{ "vendorSha256": "0000000000000000000000000000000000000000000000000000" }'
+  fi
 
-original_provider_list="$(mktemp)"
-cat providers.json > "$original_provider_list"
+  build_output="$(mktemp)"
+  set +e
+  nix-build -A "terraform-providers.$provider_name" 2>&1 | tee "$build_output"
+  set -e
+
+  vendorSha256="$(grep "got:" "$build_output" | cut -d':' -f3)"
+
+  puts "extracted vendorSha256: $vendorSha256"
+
+  update_provider "{ \"vendorSha256\": \"$vendorSha256\" }"
+fi
 
-jq --sort-keys --slurp '.[0] * .[1]' "$original_provider_list" "$updated_provider" > providers.json
+puts "done"
