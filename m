From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: verify Darwin archive before updating
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601568.patch.dbf122dae561@nixpkgs.nixlore.dev>
In-Reply-To: <601568@nixpkgs.nixlore.dev>
References: <601568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601568/commits/dbf122dae561954a8ff45490a554d4dfc90039e7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/darwin.nix |   7 +-
 pkgs/by-name/sp/spotify/update.sh  | 166 +++++++++++++++++++----------
 2 files changed, 112 insertions(+), 61 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..b623fcd07087 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -13,11 +13,10 @@ stdenv.mkDerivation {
 
   version = "1.2.98.301";
 
-  # WARNING: This Wayback Machine URL redirects to the closest timestamp.
-  # Future maintainers must manually check the timestamp exists and exactly matches at:
-  # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
+  # Spotify's ARM64 DMG URL serves the latest release. Use update.sh to find and
+  # verify a Wayback capture before changing this pin.
   src = fetchurl {
-    url = "https://web.archive.org/web/20260829115632/https://download.scdn.co/SpotifyARM64.dmg";
+    url = "https://web.archive.org/web/20260829115632id_/https://download.scdn.co/SpotifyARM64.dmg";
     hash = "sha256-iFLqFQXKPkeCHfzB6hshbZDWjumKN2u4Bj7lvl8waUY=";
   };
 
diff --git a/pkgs/by-name/sp/spotify/update.sh b/pkgs/by-name/sp/spotify/update.sh
index 246cd90bf16c..a27f615b11a0 100755
--- a/pkgs/by-name/sp/spotify/update.sh
+++ b/pkgs/by-name/sp/spotify/update.sh
@@ -1,66 +1,53 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p common-updater-scripts curl jq git gnused gnugrep libplist undmg
+#! nix-shell -i bash -p common-updater-scripts coreutils curl jq git gnused gnugrep libplist undmg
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
@@ -72,39 +59,104 @@ update_linux() {
     -e 's/rev\s*=\s*"[0-9]+"\s*;/rev = "'"${revision}"'";/' \
     -e 's/hash\s*=\s*"[^"]*"\s*;/hash = "'"${hash}"'";/' \
     -e 's/version\s*=\s*".*"\s*;/version = "'"${upstream_version}"'";/' \
-    -i "$nix_file"
+    -i "${nix_file}"
 }
 
-update_macos() {
-  nix_file="$nixpkgs/pkgs/by-name/sp/spotify/darwin.nix"
+spotify_dmg_version() (
+  if cd "$1" && undmg SpotifyARM64.dmg >&2 &&
+    plistutil -i Spotify.app/Contents/Info.plist -f json -o - |
+    jq -er '.CFBundleVersion | strings | select(test("^[0-9]+(\\.[0-9]+)+\\z"))'; then
+    return 0
+  fi
+  printf 'Could not read Spotify version from the vendor DMG\n' >&2
+  return 1
+)
+
+update_macos() (
+  local nix_file="${nixpkgs}/pkgs/by-name/sp/spotify/darwin.nix"
+  local aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
+  local archive_url="https://web.archive.org"
+  local -a curl_options=(--disable --silent --show-error --proto '=https' --proto-redir '=https' --connect-timeout 15)
+  local tmp_dir staging_dir="" vendor_dmg upstream_version current_nix_version vendor_hash vendor_digest
+  local timestamps timestamp replay_url replay_status replay_hash=""
 
   tmp_dir=$(mktemp -d)
-  trap 'rm -rf "$tmp_dir"' EXIT
+  trap 'rm -rf -- "${tmp_dir}" "${staging_dir}"' EXIT
 
-  pushd $tmp_dir
-
-  aarch64_url="https://download.scdn.co/SpotifyARM64.dmg"
-
-  curl -OL $aarch64_url
-  undmg SpotifyARM64.dmg
-  upstream_version=$(plistutil -i Spotify.app/Contents/Info.plist -f json -o - | jq -r '.CFBundleVersion')
-
-  popd
+  mkdir "${tmp_dir}/rolling"
+  vendor_dmg="${tmp_dir}/rolling/SpotifyARM64.dmg"
+  curl "${curl_options[@]}" --fail --location --max-time 300 --output "${vendor_dmg}" "${aarch64_url}"
+  upstream_version=$(spotify_dmg_version "${tmp_dir}/rolling")
 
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
+  vendor_hash=$(nix-hash --type sha256 --flat --sri "${vendor_dmg}")
+  # CDX uses RFC 4648 base32 SHA-1 digests. Use them to avoid fetching unrelated DMGs.
+  vendor_digest=$(nix-hash --type sha1 --flat --base64 "${vendor_dmg}" |
+    basenc --base64 --decode | basenc --base32 | tr -d '=\n')
+  timestamps=$(curl "${curl_options[@]}" --fail --max-time 30 --get \
+    --data-urlencode "url=${aarch64_url}" \
+    --data-urlencode 'output=json' \
+    --data-urlencode 'fl=timestamp' \
+    --data-urlencode 'filter=statuscode:200' \
+    --data-urlencode "filter=digest:${vendor_digest}" \
+    --data-urlencode 'collapse=timestamp' \
+    --data-urlencode 'limit=-3' \
+    "${archive_url}/cdx/search/cdx" |
+    jq -ers '
+      if length != 1 then error("Expected one Wayback CDX result") else .[0] end
+      | if . == [] then ""
+      elif type == "array" and .[0] == ["timestamp"] and
+        all(.[1:][]; type == "array" and length == 1 and
+          (.[0] | type == "string" and test("^[0-9]{14}\\z")))
+      then [.[1:][][0]] | unique | reverse | .[:3] | join("\n")
+      else error("Unexpected Wayback CDX response")
+      end
+    ')
+
+  while IFS= read -r timestamp && [[ -n "${timestamp}" ]]; do
+    # Fetch the raw capture without following redirects to nearby snapshots.
+    replay_url="${archive_url}/web/${timestamp}id_/${aarch64_url}"
+    replay_status=$(curl "${curl_options[@]}" --max-time 300 --output "${tmp_dir}/replay.dmg" \
+      --write-out '%{http_code}' "${replay_url}")
+    case "${replay_status}" in
+      200) ;;
+      206 | 3?? | 404 | 410)
+        printf 'Skipping Wayback capture %s (HTTP %s)\n' "${timestamp}" "${replay_status}" >&2
+        continue
+        ;;
+      *)
+        printf 'Wayback replay failed for %s (HTTP %s)\n' "${replay_url}" "${replay_status}" >&2
+        return 1
+        ;;
+    esac
+    replay_hash=$(nix-hash --type sha256 --flat --sri "${tmp_dir}/replay.dmg")
+    if [[ "${replay_hash}" == "${vendor_hash}" ]]; then
+      break
+    fi
+    printf 'Wayback capture %s differs from the Spotify vendor DMG\n' "${timestamp}" >&2
+  done <<<"${timestamps}"
+
+  if [[ "${replay_hash}" != "${vendor_hash}" ]]; then
+    printf 'Spotify %s for macOS is waiting for a matching Wayback capture.\n' "${upstream_version}" >&2
+    return 0
   fi
-}
+
+  # update-source-version edits its target in place and can fail mid-update.
+  staging_dir=$(mktemp -d "${nix_file%/*}/.spotify-update.XXXXXXXXXX")
+  cp -p "${nix_file}" "${staging_dir}/darwin.nix"
+  update-source-version "pkgsCross.aarch64-darwin.spotify" "${upstream_version}" "${vendor_hash}" "${replay_url}" \
+    --file="${staging_dir}/darwin.nix" \
+    --ignore-same-version
+  mv -f "${staging_dir}/darwin.nix" "${nix_file}"
+)
 
 update_linux
 update_macos
