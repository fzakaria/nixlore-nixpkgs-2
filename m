From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud.generate.sh: update script
Date: Mon, 17 Jul 2023 21:36:33 +0000
Message-ID: <244057.patch.e44c5c07616e@nixpkgs.nixlore.dev>
In-Reply-To: <244057@nixpkgs.nixlore.dev>
References: <244057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244057/commits/e44c5c07616ebe91bc92c1ebc04216c690ebabd8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that it can be run from any folder.
it's also now more portable as it makes sure to run with nixpkgs' sed
and jq (which were assumed to be installed before this PR).
---
 pkgs/servers/nextcloud/packages/generate.sh   | 11 +++++-----
 .../nextcloud/packages/nc4nix-shell.nix       | 21 +++++++++++++++++++
 2 files changed, 27 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/servers/nextcloud/packages/nc4nix-shell.nix

diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
index ff8957a6a34d..813d4d0704f6 100755
--- a/pkgs/servers/nextcloud/packages/generate.sh
+++ b/pkgs/servers/nextcloud/packages/generate.sh
@@ -1,14 +1,15 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix
+#!nix-shell nc4nix-shell.nix -i bash
 
 set -e
 set -u
 set -o pipefail
 set -x
 
-export NEXTCLOUD_VERSIONS=$(nix-instantiate --eval -E 'import ./nc-versions.nix {}' -A e)
+echo "versions: $NEXTCLOUD_VERSIONS"
 
-APPS=`cat nextcloud-apps.json | jq -r '.[]' | sed -z 's/\n/,/g;s/,$/\n/'`
+APPS=$(jq -r '.[]' "$SCRIPT_FOLDER"/nextcloud-apps.json | sed -z 's/\n/,/g;s/,$/\n/')
 
-nc4nix -apps $APPS
-rm *.log
+# nc4nix needs NEXTCLOUD_VERSIONS
+nc4nix -apps "$APPS"
+rm ./*.log
diff --git a/pkgs/servers/nextcloud/packages/nc4nix-shell.nix b/pkgs/servers/nextcloud/packages/nc4nix-shell.nix
new file mode 100644
index 000000000000..0a36c19f530f
--- /dev/null
+++ b/pkgs/servers/nextcloud/packages/nc4nix-shell.nix
@@ -0,0 +1,21 @@
+{ pkgs ? import ../../../.. { }
+}:
+let
+  lib = pkgs.lib;
+  n = lib.mapAttrsToList (_: v: v.version) (
+      lib.filterAttrs (k: v: builtins.match "nextcloud[0-9]+" k != null && (builtins.tryEval v.version).success)
+    pkgs);
+
+in
+
+with pkgs;
+mkShell {
+  packages = [
+    jq
+    nc4nix
+    gnused
+  ];
+
+  NEXTCLOUD_VERSIONS = lib.concatStringsSep "," n;
+  SCRIPT_FOLDER=./.;
+}
