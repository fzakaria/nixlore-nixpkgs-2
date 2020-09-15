From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coursier: add update.sh script
Date: Tue, 15 Sep 2020 09:19:32 +0000
Message-ID: <98040.patch.0b1363e508a5@nixpkgs.nixlore.dev>
In-Reply-To: <98040@nixpkgs.nixlore.dev>
References: <98040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98040/commits/0b1363e508a5969cba52049d0ba045fc7e28e3c2
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coursier/update.sh | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100755 pkgs/development/tools/coursier/update.sh

diff --git a/pkgs/development/tools/coursier/update.sh b/pkgs/development/tools/coursier/update.sh
new file mode 100755
index 000000000000..50a1ccbd6846
--- /dev/null
+++ b/pkgs/development/tools/coursier/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk
+
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [ ! -f "$ROOT/default.nix" ]; then
+  echo "ERROR: cannot find default.nix in $ROOT"
+  exit 1
+fi
+
+COURSIER_VER=$(git ls-remote --tags --refs --sort=version:refname https://github.com/coursier/coursier | awk -F"/v" '{ print $NF }' | tail -1)
+sed -i "s/version = \".*\"/version = \"${COURSIER_VER}\"/" "$ROOT/default.nix"
+
+COURSIER_ZSH_URL="https://raw.githubusercontent.com/coursier/coursier/v${COURSIER_VER}/modules/cli/src/main/resources/completions/zsh"
+COURSIER_ZSH_SHA256=$(nix-prefetch-url ${COURSIER_ZSH_URL})
+sed -i "6s/sha256 = \".*\"/sha256 = \"${COURSIER_ZSH_SHA256}\"/" "$ROOT/default.nix"
+
+COURSIER_URL="https://github.com/coursier/coursier/releases/download/v${COURSIER_VER}/coursier"
+COURSIER_SHA256=$(nix-prefetch-url ${COURSIER_URL})
+sed -i "15s/sha256 = \".*\"/sha256 = \"${COURSIER_SHA256}\"/" "$ROOT/default.nix"
