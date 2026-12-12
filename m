From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: verify Darwin archive before updating
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601568.patch.b9c30ba7cfe6@nixpkgs.nixlore.dev>
In-Reply-To: <601568@nixpkgs.nixlore.dev>
References: <601568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601568/commits/b9c30ba7cfe6127fe09b33cb039a97969b09eaa5
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/update.sh | 133 +++++++++++++++++-------------
 1 file changed, 77 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/update.sh b/pkgs/by-name/sp/spotify/update.sh
index 246cd90bf16c..0405439bbe84 100755
--- a/pkgs/by-name/sp/spotify/update.sh
+++ b/pkgs/by-name/sp/spotify/update.sh
@@ -1,66 +1,53 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i bash -p common-updater-scripts curl jq git gnused gnugrep libplist undmg
+# shellcheck shell=bash
 set -euo pipefail
 
-
-# executing this script without arguments will
-# - find the newest stable spotify version available on snapcraft (https://snapcraft.io/spotify)
-# - read the current spotify version from the current nix expression
-# - update the nix expression if the versions differ
-# - try to build the updated version, exit if that fails
-# - give instructions for upstreaming
-
-# Please test the update manually before pushing. There have been errors before
-# and because the service is proprietary and a paid account is necessary to do
-# anything with spotify automatic testing is not possible.
+# Update the Linux Snap and the archived macOS DMG when their versions change.
+# Test the updated client manually before submitting a package update.
 
 # As an optional argument you can specify the snapcraft channel to update to.
 # Default is `stable` and only stable updates should be pushed to nixpkgs. For
 # testing you may specify `candidate` or `edge`.
-
-
 channel="${1:-stable}" # stable/candidate/edge
 nixpkgs="$(git rev-parse --show-toplevel)"
 
 update_linux() {
-  nix_file="$nixpkgs/pkgs/by-name/sp/spotify/linux.nix"
-  #
-  # find the newest stable spotify version available on snapcraft
-  #
-
-  # create bash array from snap info
-  snap_info=($(
-    curl -s -H 'X-Ubuntu-Series: 16' \
-      "https://api.snapcraft.io/api/v1/snaps/details/spotify?channel=$channel" \
-    | jq --raw-output \
-      '.revision,.download_sha512,.version,.last_updated'
-  ))
+  local nix_file="${nixpkgs}/pkgs/by-name/sp/spotify/linux.nix"
+  local snap_info revision source_hash upstream_version last_updated hash current_nix_version
+
+  snap_info=$(curl --fail --silent --show-error -H 'X-Ubuntu-Series: 16' \
+    "https://api.snapcraft.io/api/v1/snaps/details/spotify?channel=${channel}" |
+    jq -er '[.revision, .download_sha512, .version, .last_updated] | select(all(.[]; . != null)) | .[]')
+  {
+    IFS= read -r revision
+    IFS= read -r source_hash
+    IFS= read -r upstream_version
+    IFS= read -r last_updated
+  } <<<"${snap_info}"
 
   # "revision" is the actual version identifier on snapcraft, the "version" is
   # just for human consumption. Revision is just an integer that gets increased
   # by one every (stable or unstable) release.
-  revision="${snap_info[0]}"
   # We need to escape the slashes
-  hash="$(nix-hash --to-sri --type sha512 ${snap_info[1]} | sed 's|/|\\/|g')"
-  upstream_version="${snap_info[2]}"
-  last_updated="${snap_info[3]}"
-  echo "Latest $channel release for Spotify on Linux is $upstream_version from $last_updated."
+  hash="$(nix-hash --to-sri --type sha512 "${source_hash}" | sed 's|/|\\/|g')"
+  echo "Latest ${channel} release for Spotify on Linux is ${upstream_version} from ${last_updated}."
   #
   # read the current spotify version from the currently *committed* nix expression
   #
 
   current_nix_version=$(
-    grep 'version\s*=' "$nix_file" \
-    | sed -Ene 's/.*"(.*)".*/\1/p'
+    grep 'version\s*=' "${nix_file}" |
+      sed -Ene 's/.*"(.*)".*/\1/p'
   )
 
-  echo "Current Spotify for Linux version in Nixpkgs: $current_nix_version"
+  echo "Current Spotify for Linux version in Nixpkgs: ${current_nix_version}"
 
   #
   # update the nix expression if the versions differ
   #
 
-  if [[ "$current_nix_version" = "$upstream_version" ]]; then
+  if [[ "${current_nix_version}" = "${upstream_version}" ]]; then
     echo "Spotify on Linux is already up-to-date"
     return
   fi
@@ -72,39 +59,73 @@ update_linux() {
     -e 's/rev\s*=\s*"[0-9]+"\s*;/rev = "'"${revision}"'";/' \
     -e 's/hash\s*=\s*"[^"]*"\s*;/hash = "'"${hash}"'";/' \
     -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
-    -i "$nix_file"
+    -i "${nix_file}"
 }
 
-update_macos() {
-  nix_file="$nixpkgs/pkgs/by-name/sp/spotify/darwin.nix"
-
-  tmp_dir=$(mktemp -d)
-  trap 'rm -rf "$tmp_dir"' EXIT
-
-  pushd $tmp_dir
+spotify_dmg_version() (
+  if cd "$1" && undmg SpotifyARM64.dmg >&2 &&
+    plistutil -i Spotify.app/Contents/Info.plist -f json -o - |
+    jq -er '.CFBundleVersion | strings | select(test("^[0-9]+(\\.[0-9]+)+\\z"))'; then
+    return 0
+  fi
+  printf 'Could not read Spotify version from the %s DMG\n' "$2" >&2
+  return 1
+)
 
-  aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
+update_macos() (
+  local nix_file="${nixpkgs}/pkgs/by-name/sp/spotify/darwin.nix"
+  local aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
+  local archive_url="https://web.archive.org"
+  local -a curl_options=(--disable --fail --silent --show-error --proto '=https' --proto-redir '=https')
+  local tmp_dir staging_dir="" upstream_version current_nix_version archived_aarch64_url replay_info archived_version hash
 
-  curl -OL $aarch64_url
-  undmg SpotifyARM64.dmg
-  upstream_version=$(plistutil -i Spotify.app/Contents/Info.plist -f json -o - | jq -r '.CFBundleVersion')
+  tmp_dir=$(mktemp -d)
+  trap 'rm -rf -- "${tmp_dir}" "${staging_dir}"' EXIT
 
-  popd
+  mkdir "${tmp_dir}/rolling"
+  curl "${curl_options[@]}" --location --output "${tmp_dir}/rolling/SpotifyARM64.dmg" "${aarch64_url}"
+  upstream_version=$(spotify_dmg_version "${tmp_dir}/rolling" rolling)
 
   current_nix_version=$(
-    grep 'version\s*=' "$nix_file" \
-    | sed -Ene 's/.*"(.*)".*/\1/p'
+    grep 'version\s*=' "${nix_file}" |
+      sed -Ene 's/.*"(.*)".*/\1/p'
   )
 
-  if [[ "$current_nix_version" != "$upstream_version" ]]; then
-    archive_url="https://web.archive.org/save"
-    archived_aarch64_url=$(curl -s -I -L -o /dev/null "$archive_url/$aarch64_url" -w '%{url_effective}')
+  if [[ "${current_nix_version}" == "${upstream_version}" ]]; then
+    return
+  fi
 
-    update-source-version "pkgsCross.aarch64-darwin.spotify" "$upstream_version" "" "$archived_aarch64_url" \
-      --file=$nix_file \
-      --ignore-same-version
+  # Read the capture redirect before Wayback can substitute a nearby replay.
+  archived_aarch64_url=$(curl "${curl_options[@]}" --head --output /dev/null \
+    --write-out '%{redirect_url}' "${archive_url}/save/${aarch64_url}")
+  if [[ ! "${archived_aarch64_url}" =~ ^"${archive_url}"/web/[0-9]{14}/"${aarch64_url}"$ ]]; then
+    echo "Unexpected Spotify archive snapshot URL: ${archived_aarch64_url}" >&2
+    return 1
   fi
-}
+
+  mkdir "${tmp_dir}/archive"
+  replay_info=$(curl "${curl_options[@]}" --location --output "${tmp_dir}/archive/SpotifyARM64.dmg" \
+    --write-out '%{http_code} %{num_redirects} %{url_effective}' "${archived_aarch64_url}")
+  if [[ "${replay_info}" != "200 0 ${archived_aarch64_url}" ]]; then
+    echo "Expected an exact Spotify archive replay at ${archived_aarch64_url}, got: ${replay_info}" >&2
+    return 1
+  fi
+
+  archived_version=$(spotify_dmg_version "${tmp_dir}/archive" archived)
+  if [[ "${archived_version}" != "${upstream_version}" ]]; then
+    echo "Spotify archive version ${archived_version} does not match ${upstream_version}" >&2
+    return 1
+  fi
+  hash=$(nix-hash --type sha256 --flat --sri "${tmp_dir}/archive/SpotifyARM64.dmg")
+
+  # update-source-version edits its target in place and can fail mid-update.
+  staging_dir=$(mktemp -d "${nix_file%/*}/.spotify-update.XXXXXXXXXX")
+  cp -p "${nix_file}" "${staging_dir}/darwin.nix"
+  update-source-version "pkgsCross.aarch64-darwin.spotify" "${upstream_version}" "${hash}" "${archived_aarch64_url}" \
+    --file="${staging_dir}/darwin.nix" \
+    --ignore-same-version
+  mv -f "${staging_dir}/darwin.nix" "${nix_file}"
+)
 
 update_linux
 update_macos
