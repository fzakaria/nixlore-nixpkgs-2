From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! fixup! mikutter: 4.0.0 -> 4.1.4
Date: Wed, 14 Apr 2021 19:57:22 +0000
Message-ID: <119454.patch.8268b5b691c9@nixpkgs.nixlore.dev>
In-Reply-To: <119454@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454/commits/8268b5b691c909d9fba3ba24393cc4b0361693d4
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mikutter/default.nix       |  2 +-
 .../instant-messengers/mikutter/update.sh         | 15 ++++++++++-----
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
index 9a56da7b6283..a77bb423a375 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
@@ -150,7 +150,7 @@ with mikutterPaths; stdenv.mkDerivation rec {
   doInstallCheck = true;
   dontWrapGApps = true; # the target is placed outside of bin/
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = [ ./update.sh version (toString ./.) ];
 
   meta = with lib; {
     description = "An extensible Mastodon client";
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.sh b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
index 1e23f11491fe..e1fbe69b1a15 100755
--- a/pkgs/applications/networking/instant-messengers/mikutter/update.sh
+++ b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
@@ -1,12 +1,12 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -I nixpkgs=../../../../.. -p bundler bundix curl jq common-updater-scripts
+#!nix-shell -i bash -p bundler bundix curl jq common-updater-scripts
 # shellcheck shell=bash
 
 set -euxo pipefail
 
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
-
 main() {
+    local currentVer="$1"
+    local scriptDir="$2"
     local latestVer
     local srcDir
 
@@ -18,15 +18,20 @@ main() {
     fi
 
     latestVer="$(queryLatestVersion)"
+    if [[ "$currentVer" == "$latestVer" ]]; then
+        echo "[INFO] mikutter is already up to date" >&2
+        exit
+    fi
+
     update-source-version "$UPDATE_NIX_ATTR_PATH" "$latestVer"
 
-    cd "$SCRIPT_DIR"
+    cd "$scriptDir"
 
     rm -rf deps
     mkdir deps
     cd deps
 
-    srcDir="$(nix-build ../../../../.. --no-out-link -A mikutter.src)"
+    srcDir="$(nix-build ../../../../../.. --no-out-link -A mikutter.src)"
     tar xvf "$srcDir" --strip-components=1
     find . -not -name Gemfile -exec rm {} \;
     find . -type d -exec rmdir -p --ignore-fail-on-non-empty {} \; || true
