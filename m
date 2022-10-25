From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-stage-control: only regen node deps when version changes
Date: Tue, 25 Oct 2022 10:24:10 +0000
Message-ID: <197708.patch.82631e1c1d08@nixpkgs.nixlore.dev>
In-Reply-To: <197708@nixpkgs.nixlore.dev>
References: <197708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197708/commits/82631e1c1d081401239805d3248c1ba23541be2d
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/open-stage-control/update.sh        | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/audio/open-stage-control/update.sh b/pkgs/applications/audio/open-stage-control/update.sh
index a8cd0e04fa68..c47d2234c4ee 100755
--- a/pkgs/applications/audio/open-stage-control/update.sh
+++ b/pkgs/applications/audio/open-stage-control/update.sh
@@ -8,18 +8,20 @@ nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixp
 # Get latest release tag
 tag="$(curl -s https://api.github.com/repos/jean-emmanuel/open-stage-control/releases/latest | jq -r .tag_name)"
 
-# Download package.json from the latest release
-curl -sSL https://raw.githubusercontent.com/jean-emmanuel/open-stage-control/"$tag"/package.json | grep -v '"electron"\|"electron-installer-debian"' >"$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json
+# Update hash
+updated="$(cd "$nixpkgs" && update-source-version "${UPDATE_NIX_ATTR_PATH:-open-stage-control}" "${tag#v}" --print-changes | jq -r length)"
 
-# Lock dependencies with node2nix
-node2nix \
-  --node-env "$nixpkgs"/pkgs/development/node-packages/node-env.nix \
-  --nodejs-16 \
-  --input "$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json \
-  --output "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-packages.nix \
-  --composition "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-composition.nix
+if [ "$updated" -gt 0 ]; then
+    # Download package.json from the latest release
+    curl -sSL https://raw.githubusercontent.com/jean-emmanuel/open-stage-control/"$tag"/package.json | grep -v '"electron"\|"electron-installer-debian"' >"$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json
 
-rm -f "$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json
+    # Lock dependencies with node2nix
+    node2nix \
+      --node-env "$nixpkgs"/pkgs/development/node-packages/node-env.nix \
+      --nodejs-16 \
+      --input "$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json \
+      --output "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-packages.nix \
+      --composition "$nixpkgs"/pkgs/applications/audio/open-stage-control/node-composition.nix
 
-# Update hash
-(cd "$nixpkgs" && update-source-version "${UPDATE_NIX_ATTR_PATH:-open-stage-control}" "${tag#v}")
+    rm -f "$nixpkgs"/pkgs/applications/audio/open-stage-control/package.json
+fi
