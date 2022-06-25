From: "Mario Hros" <git@reversity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: init at 1.0.13
Date: Sat, 25 Jun 2022 20:25:38 +0000
Message-ID: <179081.patch.1a5e3c0bd682@nixpkgs.nixlore.dev>
In-Reply-To: <179081@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081/commits/1a5e3c0bd682f6eebe1404bfdc708c391585b17d
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/tradingview/default.nix            | 65 +++++++++++++++++++
 .../applications/office/tradingview/update.sh | 47 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 114 insertions(+)
 create mode 100644 pkgs/applications/office/tradingview/default.nix
 create mode 100755 pkgs/applications/office/tradingview/update.sh

diff --git a/pkgs/applications/office/tradingview/default.nix b/pkgs/applications/office/tradingview/default.nix
new file mode 100644
index 000000000000..72bede478955
--- /dev/null
+++ b/pkgs/applications/office/tradingview/default.nix
@@ -0,0 +1,65 @@
+{ fetchurl
+, lib
+, stdenv
+, squashfsTools
+, makeWrapper
+, electron
+, libsecret
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tradingview";
+  version = "1.0.13";
+  revision = "24";
+
+  src = fetchurl {
+    url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${revision}.snap";
+    hash = "sha512-UZ8ogKdlmYkeIYC+skqxRPDd1KZYmPv+pbCW7XvvHsCs+ptkbOxaP+M82uHugmPf4aTUVU+0cI3hvjV2kTYkjA==";
+  };
+
+  nativeBuildInputs = [ squashfsTools makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # Prevent double wrapping
+  dontWrapGApps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    unsquashfs "$src" "resources/app.asar" "resources/app.asar.unpacked" "meta/gui"
+    cd squashfs-root
+    runHook postUnpack
+  '';
+
+  installPhase =
+    ''
+      runHook preInstall
+
+      # desktop file and icon
+      mkdir -p "$out/share/${pname}"
+      cp -R resources "$out/share/${pname}"
+      install -Dm644 meta/gui/${pname}.desktop "$out/share/applications/${pname}.desktop"
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace 'Icon=''${SNAP}/meta/gui/icon.png' 'Icon=${pname}' \
+        --replace 'Categories=Finance;' 'Categories=Office;Finance'
+      install -Dm644 meta/gui/icon.png $out/share/pixmaps/${pname}.png
+
+      makeWrapper ${electron}/bin/electron \
+        $out/bin/${pname} \
+        --add-flags $out/share/${pname}/resources/app.asar \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://www.tradingview.com/";
+    description = "Standalone app for the charting and trading platform";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ k3a ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/office/tradingview/update.sh b/pkgs/applications/office/tradingview/update.sh
new file mode 100755
index 000000000000..bd67756dd716
--- /dev/null
+++ b/pkgs/applications/office/tradingview/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gnugrep jq
+
+set -eu -o pipefail
+
+dirname=$(dirname "$0" | xargs realpath)
+nixpkgs=$(realpath "${dirname}/../../../..")
+attr=tradingview
+nix_file="$dirname/default.nix"
+
+channel="${1:-stable}" # stable/candidate/edge
+
+# create bash array from snap info
+snap_info=($(
+  curl -s -H 'X-Ubuntu-Series: 16' \
+    "https://api.snapcraft.io/api/v1/snaps/details/tradingview?channel=$channel" \
+  | jq --raw-output \
+    '.revision,.download_sha512,.version,.last_updated'
+))
+
+# "revision" is the actual version identifier on snapcraft, the "version" is
+# just for human consumption. Revision is just an integer that gets increased
+# by one every (stable or unstable) release.
+upstream_revision="${snap_info[0]}"
+sha512="${snap_info[1]}"
+upstream_version="${snap_info[2]}"
+last_updated="${snap_info[3]}"
+sri_hash=$(nix hash to-sri --type sha512 $sha512)
+
+current_version=$(nix-instantiate --eval -E "with import $nixpkgs {}; $attr.version or (builtins.parseDrvName $attr.name).version" | tr -d '"')
+current_revision=$(nix-instantiate --eval -E "with import $nixpkgs {}; $attr.revision or (builtins.parseDrvName $attr.name).revision" | tr -d '"')
+
+if [ "$current_version" = "$upstream_version" ]; then
+    if [ "$current_revision" = "$upstream_revision" ]; then
+        echo "tradingview is up-to-date: ${current_version} (rev $current_revision)"
+        exit 0
+    fi
+fi
+
+echo "Updating to latest $channel: $upstream_version (rev $upstream_revision)"
+
+# search-and-replace revision, hash and version
+sed -E \
+  -e 's|revision\s*=\s*"[0-9]+"\s*;|revision = "'"$upstream_revision"'";|' \
+  -e 's|hash\s*=\s*"[^"]*"\s*;|hash = "'"$sri_hash"'";|' \
+  -e 's|version\s*=\s*".*"\s*;|version = "'"$upstream_version"'";|' \
+  -i "$nix_file"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab366a1d14f6..a6c0a92e45c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35221,6 +35221,8 @@ with pkgs;
 
   tusk = callPackage ../applications/office/tusk { };
 
+  tradingview = callPackage ../applications/office/tradingview { };
+
   trufflehog = callPackage ../tools/security/trufflehog { };
 
   tvbrowser-bin = callPackage ../applications/misc/tvbrowser/bin.nix { };
