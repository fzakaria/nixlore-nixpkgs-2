From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-fallback-paths.nix: Create an update script
Date: Thu, 01 Jun 2023 21:21:05 +0000
Message-ID: <235463.patch.c097ad2db150@nixpkgs.nixlore.dev>
In-Reply-To: <235463@nixpkgs.nixlore.dev>
References: <235463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235463/commits/c097ad2db150d447bd83ec2efa8346bd95a8ae98
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nix-fallback-paths.nix    |  6 +++
 .../installer/tools/update-fallback-paths.sh  | 53 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100755 nixos/modules/installer/tools/update-fallback-paths.sh

diff --git a/nixos/modules/installer/tools/nix-fallback-paths.nix b/nixos/modules/installer/tools/nix-fallback-paths.nix
index 1058a34133b1..c3a363aa3469 100644
--- a/nixos/modules/installer/tools/nix-fallback-paths.nix
+++ b/nixos/modules/installer/tools/nix-fallback-paths.nix
@@ -1,7 +1,13 @@
+# Generated from https://hydra.nixos.org/eval/1791054
 {
+  # https://hydra.nixos.org/eval/1791054/job/build.x86_64-linux
   x86_64-linux = "/nix/store/mc43d38fibi94pp5crfwacl5gbslccd0-nix-2.13.3";
+  # https://hydra.nixos.org/eval/1791054/job/build.i686-linux
   i686-linux = "/nix/store/09m966pj26cgd4ihlg8ihl1106j3vih8-nix-2.13.3";
+  # https://hydra.nixos.org/eval/1791054/job/build.aarch64-linux
   aarch64-linux = "/nix/store/7f191d125akld27gc6jl0r13l8pl7x0h-nix-2.13.3";
+  # https://hydra.nixos.org/eval/1791054/job/build.x86_64-darwin
   x86_64-darwin = "/nix/store/1wn9jkvi2zqfjnjgg7lnp30r2q2y8whd-nix-2.13.3";
+  # https://hydra.nixos.org/eval/1791054/job/build.aarch64-darwin
   aarch64-darwin = "/nix/store/8w0v2mffa10chrf1h66cbvbpw86qmh85-nix-2.13.3";
 }
diff --git a/nixos/modules/installer/tools/update-fallback-paths.sh b/nixos/modules/installer/tools/update-fallback-paths.sh
new file mode 100755
index 000000000000..fd5f84022701
--- /dev/null
+++ b/nixos/modules/installer/tools/update-fallback-paths.sh
@@ -0,0 +1,53 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq git
+
+# This script is adapted from https://github.com/NixOS/nix/blob/27f82ef4a8fc589738ef06040dad5c0e214f97aa/maintainers/upload-release.pl#L202-L218
+
+set -euo pipefail
+
+SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+
+cd "$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
+
+if [[ "$#" -lt 1 ]]; then
+    echo "Usage: $0 EVAL_ID"
+fi
+evalId=$1
+
+evalUrl="https://hydra.nixos.org/eval/$evalId"
+buildInfo=$(curl -sSfL "$evalUrl/job/build.x86_64-linux" --header "Accept: application/json")
+releaseName=$(jq -r .nixname <<< "$buildInfo")
+version=${releaseName#nix-}
+
+expectedVersion=$(nix-instantiate --eval --strict --json -A nix.version | jq -r .)
+
+if [[ "$version" != "$expectedVersion" ]]; then
+    echo "Expected Nix version is $expectedVersion, but the given Nix Hydra evaluation is for version $version"
+    exit 1
+fi
+
+getStorePath() {
+    local jobName=$1
+    local buildInfo=$(curl -sSfL "$evalUrl/job/$jobName" --header "Accept: application/json")
+    jq -r .buildoutputs.out.path <<< "$buildInfo"
+}
+
+generateEntry() {
+    local platform=$1
+    jobName="build.$platform"
+    echo "  # $evalUrl/job/$jobName"
+    echo "  $platform = \"$(getStorePath "$jobName")\";"
+}
+
+{
+    echo "# Generated from $evalUrl"
+    echo "{"
+    generateEntry "x86_64-linux"
+    generateEntry "i686-linux"
+    generateEntry "aarch64-linux"
+    generateEntry "x86_64-darwin"
+    generateEntry "aarch64-darwin"
+    echo "}"
+} >"$SCRIPT_DIR/nix-fallback-paths.nix"
+
+echo "Successfully updated nix-fallback-paths.nix to Nix version $version"
