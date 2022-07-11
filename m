From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: add update-script
Date: Mon, 11 Jul 2022 15:36:48 +0000
Message-ID: <181127.patch.aab480ef35fe@nixpkgs.nixlore.dev>
In-Reply-To: <181127@nixpkgs.nixlore.dev>
References: <181127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181127/commits/aab480ef35feb286c2fca4365e68368c9262ff0e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/web/bun/default.nix   |  1 +
 pkgs/development/web/bun/update-script | 44 ++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100755 pkgs/development/web/bun/update-script

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index dcfad88bdcbe..2647b14e2658 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation rec {
     install -Dm 755 ./bun $out/bin/bun
     runHook postInstall
   '';
+  passthru.updateScript = ./update-script;
 
   meta = with lib; {
     homepage = "https://bun.sh";
diff --git a/pkgs/development/web/bun/update-script b/pkgs/development/web/bun/update-script
new file mode 100755
index 000000000000..e3d939708691
--- /dev/null
+++ b/pkgs/development/web/bun/update-script
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gawk
+# vim:ft=bash
+
+set -eu -o pipefail
+
+LATEST_VERSION=$(curl https://api.github.com/repos/oven-sh/bun/releases/latest | jq .tag_name -r | sed 's;bun-v\([0-9]*\.[0-9]*\.[0-9]*\);\1;g')
+
+# nix-instantiate --eval --json -E $(
+NIX_DIST=$(cat default.nix | awk '
+BEGIN {
+DIST=0
+}
+
+/dists = / {
+print "{"
+DIST=1
+}
+
+/dist = / {
+DIST=0
+}
+
+DIST==1 {
+    print $0
+}
+
+END {
+print "}"
+}
+')
+echo $NIX_DIST
+DIST_JSON=$(nix-instantiate --eval --json --strict -E "$NIX_DIST")
+echo $DIST_JSON
+
+for target in $(echo $DIST_JSON | jq '.dists | keys | join("\n")' -r); do
+    ARCH=$(echo $DIST_JSON | jq ".dists.\"$target\".arch" -r)
+    OS=$(echo $DIST_JSON | jq ".dists.\"$target\".shortName" -r)
+    SHA256=$(echo $DIST_JSON | jq ".dists.\"$target\".sha256" -r)
+    sed -i "s;$SHA256;$(nix-prefetch-url "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v$LATEST_VERSION/bun-$OS-$ARCH.zip");g" default.nix
+    echo "$ARCH $OS $SHA256"
+done
+
+sed -i "s;version = \"[^\"]*\";version = \"$LATEST_VERSION\";g" default.nix
