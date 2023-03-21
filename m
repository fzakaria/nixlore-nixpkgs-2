From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 16:08:34 +0000
Message-ID: <222376.patch.ec217b7fd568@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376/commits/ec217b7fd568c696bfadd5f180b538727e985fb5
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scalr uses its own registry, making it a very special package here.
---
 .../cluster/terraform-providers/default.nix   |  6 ++-
 .../terraform-providers/providers.json        |  9 ++++
 .../terraform-providers/update-provider       | 51 ++++++++++++++++---
 3 files changed, 58 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 07e5b7e3787b..b21367292c96 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -6,7 +6,6 @@
 , callPackage
 , config
 , writeShellScript
-
 , cdrtools # libvirt
 }:
 let
@@ -81,6 +80,11 @@ let
       checkly = automated-providers.checkly.override { spdx = "MIT"; };
       gitlab = automated-providers.gitlab.override { mkProviderFetcher = fetchFromGitLab; owner = "gitlab-org"; };
       # mkisofs needed to create ISOs holding cloud-init data and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
+      # Scalr is a very special case because it is not hosted on terraform.io. They do have the source on GitHub however.
+      scalr = automated-providers.scalr.override {
+        homepage = "https://registry.scalr.io/scalr/scalr";
+        mkProviderFetcher = fetchFromGitHub;
+      };
       libvirt = automated-providers.libvirt.overrideAttrs (_: { propagatedBuildInputs = [ cdrtools ]; });
     };
 
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 27f9e1b3505a..362831a2b52c 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -972,6 +972,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-kh1wv7cuWCC1rP0WBQW95pFg53gZTakqGoMIDMDSmt0="
   },
+  "scalr": {
+    "hash": "sha256-you7ohHHLbTAzwkEiErPSgf8Ppuw+EoZ+CDfOi35J4w=",
+    "homepage": "https://registry.scalr.io/scalr/scalr",
+    "owner": "scalr",
+    "repo": "terraform-provider-scalr",
+    "rev": "v1.0.4",
+    "spdx": "MPL-2.0",
+    "vendorHash": "sha256-eTTMxUb097ycHOxPzPRarTdvEhogojMhZRoZMmPCMPA="
+  },
   "secret": {
     "hash": "sha256-MmAnA/4SAPqLY/gYcJSTnEttQTsDd2kEdkQjQj6Bb+A=",
     "homepage": "https://registry.terraform.io/providers/numtide/secret",
diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
index aaa8a44d60c0..af52e2555921 100755
--- a/pkgs/applications/networking/cluster/terraform-providers/update-provider
+++ b/pkgs/applications/networking/cluster/terraform-providers/update-provider
@@ -7,6 +7,7 @@
 # provider source address.
 #
 set -euo pipefail
+set -x
 shopt -s inherit_errexit
 
 show_usage() {
@@ -36,6 +37,24 @@ force=
 provider=
 spdx=1
 
+# Providers that are not hosted on terraform.io and have their source code in GitHub, using GitHub releases.
+# This allows us to override values and use GitHub's release API to retrieve the values we need instead of TFC.
+declare -A github_providers=(
+    ["scalr","org"]="scalr"
+    ["scalr","repo"]="terraform-provider-scalr"
+    ["scalr","homepage"]="https://registry.scalr.io/scalr/scalr"
+)
+
+function is_github_provider {
+    local provider=$1
+    local provider_key="$provider,org"
+    if [[ -n github_providers[$provider_key] ]]; then
+        return 0
+    else
+        return 1
+    fi
+}
+
 while [[ $# -gt 0 ]]; do
   case "$1" in
   -h | --help)
@@ -101,8 +120,13 @@ echo_provider() {
 pushd "$(dirname "$0")" >/dev/null
 
 if [[ ${provider} =~ ^[^/]+/[^/]+$ ]]; then
-  homepage="https://registry.terraform.io/providers/${provider}"
   provider=$(basename "${provider}")
+  if is_github_provider "$provider"; then
+    homepage_key="${provider},homepage"
+    homepage=${github_providers[$homepage_key]}
+  else
+    homepage="https://registry.terraform.io/providers/${provider}"
+  fi
   echo_provider "init"
   update_attr homepage "${homepage}"
   # create empty stings so nix-prefetch works
@@ -112,10 +136,19 @@ fi
 
 homepage="$(read_attr homepage)"
 
-registry_response=$(curl -s "${homepage//providers/v1/providers}")
-
 old_rev="$(read_attr rev)"
-rev="$(jq -r '.tag' <<<"${registry_response}")"
+
+if is_github_provider "$provider"; then
+  org_key="${provider},org"
+  org=${github_providers[$org_key]}
+  repo_key="${provider},repo"
+  repo=${github_providers[$repo_key]}
+  rev=$(curl "https://api.github.com/repos/$org/$repo/releases/latest" | jq -r '.name')
+else
+  registry_response=$(curl -s "${homepage//providers/v1/providers}")
+  rev="$(jq -r '.tag' <<<"${registry_response}")"
+fi
+
 if [[ ${force} != 1 ]]; then
   if [[ ${old_rev} == "${rev}" ]]; then
     echo_provider "already at version ${rev}"
@@ -129,11 +162,15 @@ fi
 echo_provider "updating from ${old_rev} to ${rev}"
 update_attr rev "${rev}"
 
-provider_source_url="$(jq -r '.source' <<<"${registry_response}")"
+if is_github_provider "$provider"; then
+  provider_source_url="https://github.com/$org/$repo}"
+else
+  provider_source_url="$(jq -r '.source' <<<"${registry_response}")"
+  org="$(echo "${provider_source_url}" | cut -d '/' -f 4)"
+  repo="$(echo "${provider_source_url}" | cut -d '/' -f 5)"
+fi
 
-org="$(echo "${provider_source_url}" | cut -d '/' -f 4)"
 update_attr owner "${org}"
-repo="$(echo "${provider_source_url}" | cut -d '/' -f 5)"
 update_attr repo "${repo}"
 
 if [[ ${spdx} == 1 ]]; then
