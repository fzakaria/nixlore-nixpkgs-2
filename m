From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osu-lazer-bin: 2023.301.0 -> 2023.305.0
Date: Tue, 07 Mar 2023 09:02:19 +0000
Message-ID: <219954.patch.0645548e9d0c@nixpkgs.nixlore.dev>
In-Reply-To: <219954@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954/commits/0645548e9d0c3d1082f9c78f26ae26bc054f1965
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer/bin.nix   | 12 +++++-------
 pkgs/games/osu-lazer/update.sh | 20 ++++++++++++++++++--
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
index f8135c01b527..19fe75ca82eb 100644
--- a/pkgs/games/osu-lazer/bin.nix
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -7,21 +7,19 @@
 
 let
   pname = "osu-lazer-bin";
-  version = "2023.301.0";
+  version = "2023.305.0";
   name = "${pname}-${version}";
 
   file = {
     aarch64-darwin = "osu.app.Apple.Silicon.zip";
     x86_64-darwin = "osu.app.Intel.zip";
-    aarch64-linux = "osu.AppImage";
     x86_64-linux = "osu.AppImage";
   }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
 
   fileHash = {
-    aarch64-darwin = "sha256-INZEL78JusTjTHaK0LugfQlA+HRfkpLE/LhJUU++Hsc=";
-    x86_64-darwin = "sha256-eM0aIxbxKgbNiWfKwP70UeFJHi1GN6uu58NoL57p6hU";
-    aarch64-linux = "sha256-0c74bGOY9f2K52xE7CZy/i3OfyCC+a6XGI30c6hI7jM=";
-    x86_64-linux = "sha256-0c74bGOY9f2K52xE7CZy/i3OfyCC+a6XGI30c6hI7jM=";
+    aarch64-darwin = "sha256-vfDEEU+InD5uIc1QKceM2SN1GlWV93DySn3ik1MSYf4=";
+    x86_64-darwin = "sha256-dK+qqwBzuPXHqQk8U3TpWQBWEz+8S9GHShVwTTq2BBQ=";
+    x86_64-linux = "sha256-W3XJ7HtJM5iFI8OOTTu8IBHMerZSCETHMemkoTislK8=";
   }.${stdenv.system};
 
   linux = appimageTools.wrapType2 rec {
@@ -78,7 +76,7 @@ let
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ delan stepbrobd ];
     mainProgram = "osu!";
-    platforms = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
+    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
   };
 in
 if stdenv.isDarwin
diff --git a/pkgs/games/osu-lazer/update.sh b/pkgs/games/osu-lazer/update.sh
index df1dbcc3c519..3a4c96000ea6 100755
--- a/pkgs/games/osu-lazer/update.sh
+++ b/pkgs/games/osu-lazer/update.sh
@@ -3,7 +3,8 @@
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-deps_file="$(realpath "./deps.nix")"
+deps_file="$(realpath ./deps.nix)"
+bin_file="$(realpath ./bin.nix)"
 
 new_version="$(curl -s "https://api.github.com/repos/ppy/osu/releases?per_page=1" | jq -r '.[0].name')"
 old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
@@ -15,7 +16,22 @@ fi
 cd ../../..
 
 if [[ "$1" != "--deps-only" ]]; then
-    update-source-version osu-lazer "$new_version"
+  update-source-version osu-lazer "$new_version"
+  sed -Ei.bak '/ *version = "/s/".+"/"'"$new_version"'"/' "$bin_file"
+  rm "$bin_file.bak"
+  for pair in \
+    'aarch64-darwin osu.app.Apple.Silicon.zip' \
+    'x86_64-darwin osu.app.Intel.zip' \
+    'x86_64-linux osu.AppImage' \
+  ; do
+    set -- $pair
+    nix-prefetch-url "https://github.com/ppy/osu/releases/download/$new_version/$2" | while read -r hash; do
+      nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash" | while read -r hash; do
+        sed -Ei.bak '/ *'"$1"' = "sha256-/s@".+"@"'"$hash"'"@' "$bin_file"
+        rm "$bin_file.bak"
+      done
+    done
+  done
 fi
 
 $(nix-build . -A osu-lazer.fetch-deps --no-out-link) "$deps_file"
