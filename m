From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: verify Darwin archive before updating
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601568.patch.1dbafdd9cd4e@nixpkgs.nixlore.dev>
In-Reply-To: <601568@nixpkgs.nixlore.dev>
References: <601568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601568/commits/1dbafdd9cd4e1e76be45f2cf316af995c67aeccc
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/update.sh | 75 +++++++++++++++++++++++--------
 1 file changed, 56 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/update.sh b/pkgs/by-name/sp/spotify/update.sh
index 246cd90bf16c..ff7571b4173d 100755
--- a/pkgs/by-name/sp/spotify/update.sh
+++ b/pkgs/by-name/sp/spotify/update.sh
@@ -75,36 +75,73 @@ update_linux() {
     -i "$nix_file"
 }
 
-update_macos() {
-  nix_file="$nixpkgs/pkgs/by-name/sp/spotify/darwin.nix"
+spotify_dmg_version() (
+  cd "$1" || return
+  undmg SpotifyARM64.dmg >&2 || return
+  plistutil -i Spotify.app/Contents/Info.plist -f json -o - \
+    | jq -er '.CFBundleVersion | strings | select(test("^[0-9]+(\\.[0-9]+)+\\z"))'
+)
+
+update_macos() (
+  local nix_file="$nixpkgs/pkgs/by-name/sp/spotify/darwin.nix"
+  local aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
+  local archive_url="https://web.archive.org"
+  local -a curl_options=(--disable --fail --silent --show-error --proto '=https' --proto-redir '=https')
+  local tmp_dir staging_dir="" upstream_version current_nix_version archived_aarch64_url replay_info archived_version hash
 
   tmp_dir=$(mktemp -d)
-  trap 'rm -rf "$tmp_dir"' EXIT
+  trap 'rm -rf -- "$tmp_dir" "$staging_dir"' EXIT
 
-  pushd $tmp_dir
-
-  aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
-
-  curl -OL $aarch64_url
-  undmg SpotifyARM64.dmg
-  upstream_version=$(plistutil -i Spotify.app/Contents/Info.plist -f json -o - | jq -r '.CFBundleVersion')
-
-  popd
+  mkdir "$tmp_dir/rolling"
+  curl "${curl_options[@]}" --location --output "$tmp_dir/rolling/SpotifyARM64.dmg" "$aarch64_url"
+  if ! upstream_version=$(spotify_dmg_version "$tmp_dir/rolling"); then
+    echo "Could not read Spotify version from the rolling DMG" >&2
+    return 1
+  fi
 
   current_nix_version=$(
     grep 'version\s*=' "$nix_file" \
     | sed -Ene 's/.*"(.*)".*/\1/p'
   )
 
-  if [[ "$current_nix_version" != "$upstream_version" ]]; then
-    archive_url="https://web.archive.org/save"
-    archived_aarch64_url=$(curl -s -I -L -o /dev/null "$archive_url/$aarch64_url" -w '%{url_effective}')
+  if [[ "$current_nix_version" == "$upstream_version" ]]; then
+    return
+  fi
+
+  # Read the capture redirect before Wayback can substitute a nearby replay.
+  archived_aarch64_url=$(curl "${curl_options[@]}" --head --output /dev/null \
+    --write-out '%{redirect_url}' "$archive_url/save/$aarch64_url")
+  if [[ ! "$archived_aarch64_url" =~ ^"$archive_url"/web/[0-9]{14}/"$aarch64_url"$ ]]; then
+    echo "Unexpected Spotify archive snapshot URL: $archived_aarch64_url" >&2
+    return 1
+  fi
 
-    update-source-version "pkgsCross.aarch64-darwin.spotify" "$upstream_version" "" "$archived_aarch64_url" \
-      --file=$nix_file \
-      --ignore-same-version
+  mkdir "$tmp_dir/archive"
+  replay_info=$(curl "${curl_options[@]}" --location --output "$tmp_dir/archive/SpotifyARM64.dmg" \
+    --write-out '%{http_code} %{num_redirects} %{url_effective}' "$archived_aarch64_url")
+  if [[ "$replay_info" != "200 0 $archived_aarch64_url" ]]; then
+    echo "Expected an exact Spotify archive replay at $archived_aarch64_url, got: $replay_info" >&2
+    return 1
   fi
-}
+
+  if ! archived_version=$(spotify_dmg_version "$tmp_dir/archive"); then
+    echo "Could not read Spotify version from the archived DMG" >&2
+    return 1
+  fi
+  if [[ "$archived_version" != "$upstream_version" ]]; then
+    echo "Spotify archive version $archived_version does not match $upstream_version" >&2
+    return 1
+  fi
+  hash=$(nix-hash --type sha256 --flat --sri "$tmp_dir/archive/SpotifyARM64.dmg")
+
+  # update-source-version edits its target in place and can fail mid-update.
+  staging_dir=$(mktemp -d "${nix_file%/*}/.spotify-update.XXXXXXXXXX")
+  cp -p "$nix_file" "$staging_dir/darwin.nix"
+  update-source-version "pkgsCross.aarch64-darwin.spotify" "$upstream_version" "$hash" "$archived_aarch64_url" \
+    --file="$staging_dir/darwin.nix" \
+    --ignore-same-version
+  mv -f "$staging_dir/darwin.nix" "$nix_file"
+)
 
 update_linux
 update_macos
