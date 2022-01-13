From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] refactor(pulumi): use gh for increased rate limit and parallelize pulumi downloads
Date: Thu, 13 Jan 2022 12:18:54 +0000
Message-ID: <154880.patch.576ad64ecf35@nixpkgs.nixlore.dev>
In-Reply-To: <154880@nixpkgs.nixlore.dev>
References: <154880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154880/commits/576ad64ecf35c0b722b2c2890c6949d068484e11
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update.sh | 54 ++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
index 9a185646a7c8..9f2b3aba877a 100755
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -1,9 +1,6 @@
 #!/usr/bin/env bash
 # Bash 3 compatible for Darwin
 
-# For getting the latest version of plugins automatically
-API_URL="https://api.github.com/repos/pulumi"
-
 # Version of Pulumi from
 # https://www.pulumi.com/docs/get-started/install/versions/
 VERSION="3.21.0"
@@ -11,6 +8,7 @@ VERSION="3.21.0"
 # An array of plugin names. The respective repository inside Pulumi's
 # Github organization is called pulumi-$name by convention.
 
+declare -a pulumi_repos
 pulumi_repos=(
     "auth0"
     "aws"
@@ -42,12 +40,16 @@ pulumi_repos=(
 
 # Dynamically builds the plugin array, using the API for getting the
 # latest version.
+plugin_num=0
 plugins=()
 for key in "${pulumi_repos[@]}"; do
-    repo="pulumi-${key}"
-    plugins+=("${key}=$(curl -s ${API_URL}/${repo}/releases/latest | jq -M -r .tag_name | sed 's/v//g')")
+    plugin="${key}=$(gh api "repos/pulumi/pulumi-${key}/releases/latest" --jq '.tag_name | sub("^v"; "")')"
+    printf "%20s: %s of %s\r" "${plugin}" "${plugin_num}" "${#pulumi_repos[@]}"
+    plugins+=("${plugin}")
     sleep 1
+    ((++plugin_num))
 done
+printf "\n"
 
 function genMainSrc() {
     local url="https://get.pulumi.com/releases/sdk/pulumi-v${VERSION}-${1}-${2}.tar.gz"
@@ -59,24 +61,46 @@ function genMainSrc() {
     echo "      }"
 }
 
+function genSrc() {
+    local url="${1}"
+    local plug="${2}"
+    local tmpdir="${3}"
+
+    local sha256
+    sha256=$(nix-prefetch-url "$url")
+
+    {
+      if [ -n "$sha256" ]; then  # file exists
+          echo "      {"
+          echo "        url = \"${url}\";"
+          echo "        sha256 = \"$sha256\";"
+          echo "      }"
+      else
+          echo "      # pulumi-resource-${plug} skipped (does not exist on remote)"
+      fi
+    } > "${tmpdir}/${plug}.nix"
+}
+
 function genSrcs() {
+    local tmpdir
+    tmpdir="$(mktemp -d)"
+
+    local i=0
+
     for plugVers in "${plugins[@]}"; do
         local plug=${plugVers%=*}
         local version=${plugVers#*=}
         # url as defined here
         # https://github.com/pulumi/pulumi/blob/06d4dde8898b2a0de2c3c7ff8e45f97495b89d82/pkg/workspace/plugins.go#L197
         local url="https://api.pulumi.com/releases/plugins/pulumi-resource-${plug}-v${version}-${1}-${2}.tar.gz"
-        local sha256
-        sha256=$(nix-prefetch-url "$url")
-        if [ "$sha256" ]; then  # file exists
-            echo "      {"
-            echo "        url = \"${url}\";"
-            echo "        sha256 = \"$sha256\";"
-            echo "      }"
-        else
-            echo "      # pulumi-resource-${plug} skipped (does not exist on remote)"
-        fi
+        genSrc "${url}" "${plug}" "${tmpdir}" &
+        ((++i))
     done
+
+    wait
+
+    find "${tmpdir}" -name '*.nix' -print0 | sort -z | xargs -r0 cat
+    rm -r "${tmpdir}"
 }
 
 {
