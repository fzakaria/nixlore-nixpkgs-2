From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jose.lafuente@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add nixpkgsUpdater
Date: Tue, 28 Feb 2023 16:31:09 +0000
Message-ID: <218834.patch.337061d8910e@nixpkgs.nixlore.dev>
In-Reply-To: <218834@nixpkgs.nixlore.dev>
References: <218834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218834/commits/337061d8910ee1fa440485af80b39bf68ab4af43
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #217679
---
 pkgs/nixpkgs-updater/default.nix       | 68 +++++++++++++++++++
 pkgs/nixpkgs-updater/src-from-json.nix | 26 ++++++++
 pkgs/nixpkgs-updater/utils.sh          | 92 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 ++
 4 files changed, 190 insertions(+)
 create mode 100644 pkgs/nixpkgs-updater/default.nix
 create mode 100644 pkgs/nixpkgs-updater/src-from-json.nix
 create mode 100644 pkgs/nixpkgs-updater/utils.sh

diff --git a/pkgs/nixpkgs-updater/default.nix b/pkgs/nixpkgs-updater/default.nix
new file mode 100644
index 000000000000..de29daab6cb5
--- /dev/null
+++ b/pkgs/nixpkgs-updater/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, jq
+, curl
+, nurl
+, nix
+, writeShellApplication
+, runCommand
+}:
+
+{ fetcher, fetcherArgs, syncFiles, getLastVersion ? null }:
+
+let
+  submodules = fetcherArgs: if fetcherArgs.fetchSubmodules or false then "true" else "false";
+
+  userGetVersion =
+    ''
+      if [ ! -d "${getLastVersion}" ] && [ -x "${getLastVersion}" ]; then
+          ${getLastVersion}
+      else
+          bin=(${getLastVersion}/bin/*)
+          ''${bin[0]}
+      fi
+    '';
+
+  scriptArgs =
+    if fetcher == "fetchFromGitHub" then
+      assert fetcherArgs ? "owner";
+      assert fetcherArgs ? "repo";
+      let
+        repo = "${fetcherArgs.owner}/${fetcherArgs.repo}";
+        domain = fetcherArgs.domain or "github.com";
+      in
+      {
+        getVersionCmd = ''get_last_github_tag "${repo}" "${domain}"'';
+        upstreamUrl = "https://${domain}/${repo}";
+      }
+
+    else if fetcher == "fetchgit" then
+      assert fetcherArgs ? "url";
+      {
+        getVersionCmd = ''get_last_git_tag "${fetcherArgs.url}"'';
+        upstreamUrl = fetcherArgs.url;
+      }
+
+    else abort "Invalid fetcher: ${fetcher}";
+
+  nixpkgsUpdater = writeShellApplication
+    {
+      name = "nixpkgs-updater-script";
+
+      runtimeInputs = [ nix curl jq nurl ];
+
+      text =
+        let getVersionCmd = if !(builtins.isNull getLastVersion) then userGetVersion else scriptArgs.getVersionCmd; in
+        ''
+          # shellcheck disable=1091
+          source ${./utils.sh}
+          version=$(${getVersionCmd})
+          nurl_info=$(get_nurl_info "${fetcher}" "${scriptArgs.upstreamUrl}" "$version" "${submodules fetcherArgs}")
+          update_info '${builtins.toJSON fetcherArgs}' '${builtins.toJSON syncFiles}' "$nurl_info"
+        '';
+    };
+in
+runCommand "nixpkgs-updater" { }
+  ''
+    ln -s ${nixpkgsUpdater}/bin/nixpkgs-updater-script $out
+  ''
diff --git a/pkgs/nixpkgs-updater/src-from-json.nix b/pkgs/nixpkgs-updater/src-from-json.nix
new file mode 100644
index 000000000000..87a363f7c36c
--- /dev/null
+++ b/pkgs/nixpkgs-updater/src-from-json.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+infoPath:
+
+if lib.isPath infoPath && (builtins.baseNameOf infoPath == "info.json")
+
+then
+
+  let info = lib.importJSON infoPath; in
+
+  if info.fetcher == "fetchFromGitHub" then
+    {
+      src = fetchFromGitHub info.fetcherArgs;
+      version = info.version;
+    }
+  else
+    abort "Invalid fetcher: ${info.fetcher}"
+
+else
+  {
+    src = infoPath;
+    version = "DEV";
+  }
diff --git a/pkgs/nixpkgs-updater/utils.sh b/pkgs/nixpkgs-updater/utils.sh
new file mode 100644
index 000000000000..ff1a40aeb043
--- /dev/null
+++ b/pkgs/nixpkgs-updater/utils.sh
@@ -0,0 +1,92 @@
+# shellcheck shell=bash
+
+set -eu
+set -o pipefail
+
+get_last_github_tag() {
+    repo=$1
+    domain=${2:-github.com}
+    curl -s "https://api.${domain}/repos/${repo}/tags" | jq -r '.[0].name'
+}
+
+get_last_git_tag() {
+    repo=$1
+    git -c 'versionsort.suffix=-' \
+        ls-remote --exit-code --refs --sort='version:refname' --tags "$repo" |
+        tail --lines=1 |
+        cut --delimiter='/' --fields=3
+}
+
+# Convert a version string to a derivation version
+# e.g.: v1.0 -> 1.0
+derivation_version() {
+    version=$1
+    echo "${version#v}"
+}
+
+# Input:
+#  - fetcher: fetcher name. E.g.: fetchFromGitHub, fetchgit, ...
+#  - url: Upstream URL. E.g: https://github.com/NixOS/nix
+#  - version: Version to fetch. E.g.: 1.0
+#  - submodules: Fetch submodules, true or false.
+# Output:
+#  JSON with fetcher name, fetcher arguments, version and nix prefetch command
+get_nurl_info() {
+    fetcher=$1
+    url=$2
+    version=$3
+    submodules=$4
+
+    tmp_file="$(mktemp)"
+    trap 'rm -rf -- "$tmp_file"' EXIT
+
+    nurl_out=$(nurl --json --fetcher "$fetcher" "--submodules=$submodules" "$url" "$version" 2> >(tee "$tmp_file" >&2))
+    nix_prefetch_cmd=$(cat "$tmp_file")
+
+    # Remove '$ ' from the command
+    nix_prefetch_cmd=${nix_prefetch_cmd#"$ "}
+
+    jq -n \
+        --arg fetcher "$fetcher" \
+        --argjson nurl_out "$nurl_out" \
+        --arg nix_prefetch_cmd "$nix_prefetch_cmd" \
+        --arg version "$(derivation_version "$version")" \
+        '{"fetcher": $fetcher,
+          "fetcher_args": ($nurl_out.args),
+          "nix_prefetch_cmd": $nix_prefetch_cmd,
+          "version": $version
+         }'
+}
+
+# Input:
+#  - user_args: fetcherArgs values defined by the user
+#  - sync_files: list of files to sync defined by the user
+#  - nurl_info: get_nurl_info output
+# Output:
+#  Copies syncFiles, and generates a info.json file in the current working directory
+update_info() {
+    user_args=$1
+    sync_files=$2
+    nurl_info=$3
+
+    nix_prefetch_cmd="$(jq -r ".nix_prefetch_cmd" <<<"$nurl_info")"
+    storePath="$(eval "$nix_prefetch_cmd" | jq -r ".storePath")"
+
+    # JSON array to bash array
+    declare -a sync_files_array
+    mapfile -t sync_files_array < <(jq -r ".[]" <<<"$sync_files")
+
+    for f in "${sync_files_array[@]}"; do
+        cp -r --no-preserve=mode "${storePath}/${f}" .
+    done
+
+    jq -n \
+        --argjson user_args "$user_args" \
+        --argjson sync_files "$sync_files" \
+        --argjson nurl_info "$nurl_info" \
+        '{"fetcher": ($nurl_info.fetcher),
+          "fetcherArgs": ($user_args + $nurl_info.fetcher_args),
+          "syncFiles": $sync_files,
+          "version": ($nurl_info.version)
+         }' >info.json
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c21e19f859b1..816a7bb0333a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -120,6 +120,10 @@ with pkgs;
 
   ### Nixpkgs maintainer tools
 
+  nixpkgsUpdater = callPackage ../nixpkgs-updater/default.nix { };
+
+  srcFromJSON = callPackage ../nixpkgs-updater/src-from-json.nix { };
+
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
 
   nixpkgs-lint = callPackage ../../maintainers/scripts/nixpkgs-lint.nix { };
