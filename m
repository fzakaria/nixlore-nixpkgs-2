From: "klchen0112" <klchen0112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] plexamp: use sha256 in linux installation
Date: Wed, 09 Aug 2023 06:06:11 +0000
Message-ID: <248091.patch.378ade7f8559@nixpkgs.nixlore.dev>
In-Reply-To: <248091@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091/commits/378ade7f855970c718851aa4d1fe179387300c8b
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/linux.nix     | 18 +++----
 .../audio/plexamp/update-plexamp.sh           | 54 -------------------
 2 files changed, 6 insertions(+), 66 deletions(-)
 delete mode 100755 pkgs/applications/audio/plexamp/update-plexamp.sh

diff --git a/pkgs/applications/audio/plexamp/linux.nix b/pkgs/applications/audio/plexamp/linux.nix
index d7cc293d5b79..f3944f3a34c0 100644
--- a/pkgs/applications/audio/plexamp/linux.nix
+++ b/pkgs/applications/audio/plexamp/linux.nix
@@ -1,32 +1,26 @@
-{ lib, fetchurl, appimageTools, pkgs, pname, version, meta, ... }:
+{ lib, fetchurl, appimageTools, pkgs, pname, version, meta }:
 
 let
   inherit pname version meta;
-  name = "${pname}-${version}";
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    sha512 = "7NQmH42yzItReQ5WPdcbNPr/xed74H4UyDNlX5PGmoJRBpV1RdeuW1KRweIWfYNhw0KeqULVTjr/aCggoWp4WA==";
+    sha256 = "sha256-L0088wEhLIWwEB01E85tChRjW4zykYZSsVbLvsvcYHI=";
   };
 
   appimageContents = appimageTools.extractType2 {
-    inherit name pname version src;
+    inherit pname version src;
   };
 in
 appimageTools.wrapType2 {
-  inherit name pname version src meta;
+  inherit pname version src meta;
 
   multiArch = false; # no 32bit needed
-  extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
 
   extraInstallCommands = ''
-    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
     install -m 444 -D ${appimageContents}/plexamp.png \
       $out/share/icons/hicolor/512x512/apps/plexamp.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    substituteInPlace $out/share/applications/plexamp.desktop \
+      --replace 'Exec=AppRun' 'Exec=plexamp-${version}'
   '';
-
-  passthru.updateScript = ./update-plexamp.sh;
 }
diff --git a/pkgs/applications/audio/plexamp/update-plexamp.sh b/pkgs/applications/audio/plexamp/update-plexamp.sh
deleted file mode 100755
index b6b8def1e310..000000000000
--- a/pkgs/applications/audio/plexamp/update-plexamp.sh
+++ /dev/null
@@ -1,54 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -p yq bash curl bc ripgrep
-#! nix-shell -i bash
-
-set -Eeuxo pipefail
-
-cleanup() {
-    rm -rf "$TMPDIR"
-}
-
-trap cleanup EXIT
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-if [ ! -f "$ROOT/default.nix" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
-  exit 1
-fi
-
-if [ "$(basename "$ROOT")" != plexamp ]; then
-  echo "ERROR: folder not named plexamp"
-  exit 1
-fi
-
-TMPDIR="$(mktemp -d)"
-
-VERSION_FILE="$TMPDIR/version.yml"
-VERSION_URL="https://plexamp.plex.tv/plexamp.plex.tv/desktop/latest-linux.yml"
-curl "$VERSION_URL" -o "$VERSION_FILE"
-
-VERSION="$(yq -r .version "$VERSION_FILE")"
-SHA512="$(yq -r .sha512 "$VERSION_FILE")"
-
-DEFAULT_NIX="$ROOT/default.nix"
-WORKING_NIX="$TMPDIR/default.nix"
-cp "$DEFAULT_NIX" "$WORKING_NIX"
-
-sed -i "s@version = .*;@version = \"$VERSION\";@g" "$WORKING_NIX"
-
-if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
-  echo "WARNING: no changes"
-  exit 0
-fi
-
-# update sha hash (convenietly provided)
-sed -i "s@sha.* = .*;@sha512 = \"$SHA512\";@g" "$WORKING_NIX"
-
-# update the changelog ("just" increment the number)
-CHANGELOG_URL=$(rg --only-matching 'changelog = "(.+)";' --replace '$1' $WORKING_NIX)
-CHANGELOG_NUMBER=$(rg --only-matching '.*/([0-9]+)' --replace '$1' <<< $CHANGELOG_URL)
-NEXT_CHANGELOG=$(($CHANGELOG_NUMBER + 1))
-NEXT_URL=$(rg --only-matching '(.*)/[0-9]+' --replace "\$1/$NEXT_CHANGELOG" <<< $CHANGELOG_URL)
-sed -i "s@changelog = \".*\";@changelog = \"$NEXT_URL\";@" $WORKING_NIX
-
-mv $WORKING_NIX $DEFAULT_NIX
