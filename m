From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jose.lafuente@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Helpers to share nix expressions with upstream
Date: Fri, 10 Mar 2023 18:57:34 +0000
Message-ID: <220530.patch.418fc6ee5461@nixpkgs.nixlore.dev>
In-Reply-To: <220530@nixpkgs.nixlore.dev>
References: <220530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220530/commits/418fc6ee5461ebefd305f109ecf6392751c23da8
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/simple-pkg/default.nix | 59 ++++++++++++++++
 pkgs/applications/misc/simple-pkg/info.json   | 10 +++
 pkgs/nixpkgs-updater/default.nix              | 67 +++++++++++++++++++
 pkgs/nixpkgs-updater/src-from-json.nix        | 49 ++++++++++++++
 pkgs/nixpkgs-updater/utils.sh                 | 63 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 6 files changed, 254 insertions(+)
 create mode 100644 pkgs/applications/misc/simple-pkg/default.nix
 create mode 100644 pkgs/applications/misc/simple-pkg/info.json
 create mode 100644 pkgs/nixpkgs-updater/default.nix
 create mode 100644 pkgs/nixpkgs-updater/src-from-json.nix
 create mode 100644 pkgs/nixpkgs-updater/utils.sh

diff --git a/pkgs/applications/misc/simple-pkg/default.nix b/pkgs/applications/misc/simple-pkg/default.nix
new file mode 100644
index 000000000000..7c5ad262f91b
--- /dev/null
+++ b/pkgs/applications/misc/simple-pkg/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, autoreconfHook
+
+  # New helper functions
+, nixpkgsUpdater # Optional
+, srcFromJSON
+
+  # projectInfo is overloaded, it can be:
+  # - Path to an "info.json" file (That's the case in nixpkgs)
+  # - Attribute set with values to use in mkDerivation
+, projectInfo ? srcFromJSON ./info.json
+}:
+
+stdenv.mkDerivation {
+  pname = "simple";
+
+  inherit (projectInfo) src version;
+
+  nativeBuildInputs = [ autoreconfHook ];
+  preAutoreconf = "cd src";
+
+  # nixpkgsUpdater is optional, we can define our own function to update info.json
+  passthru.updateScript = nixpkgsUpdater {
+    # See
+    # https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers
+    # Supported fetchers: fetchFromGitHub, fetchgit
+    fetcher = "fetchFromGitHub";
+
+    # Extra args for the fetcher function
+    # All the arguments we want to pass to the underlaying fetch function (fetchgit, fetchFromGitHub, ...),
+    # except hash and rev
+    fetcherArgs = {
+      owner = "jlesquembre";
+      repo = "simple-flake";
+    };
+
+    # Optionally, we can provide a script to find the latest version. If not provided, the default one is used
+    # getLastVersion =
+    #   writeShellApplication {
+    #     name = "get-last-version";
+    #     runtimeInputs = [ curl jq ];
+    #     text =
+    #       ''
+    #         curl -s "https://api.github.com/repos/jlesquembre/simple-flake/tags" | jq -r '.[0].name'
+    #       '';
+    #   };
+  };
+
+  meta = with lib; {
+    description = "A simple package";
+    homepage = "https://test.com/";
+    license = licenses.epl10;
+    longDescription = ''
+    '';
+    maintainers = with maintainers; [ jlesquembre ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/misc/simple-pkg/info.json b/pkgs/applications/misc/simple-pkg/info.json
new file mode 100644
index 000000000000..783c0a4cf1cc
--- /dev/null
+++ b/pkgs/applications/misc/simple-pkg/info.json
@@ -0,0 +1,10 @@
+{
+  "fetcher": "fetchFromGitHub",
+  "fetcherArgs": {
+    "hash": "sha256-x9BrU5hj6HsnRudt7a7qEJOTX2WU1UdAxiPK40NLvew=",
+    "owner": "jlesquembre",
+    "repo": "simple-flake",
+    "rev": "v1.0"
+  },
+  "version": "1.0"
+}
diff --git a/pkgs/nixpkgs-updater/default.nix b/pkgs/nixpkgs-updater/default.nix
new file mode 100644
index 000000000000..4dc7a2c56516
--- /dev/null
+++ b/pkgs/nixpkgs-updater/default.nix
@@ -0,0 +1,67 @@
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
+{ fetcher, fetcherArgs, getLastVersion ? null }:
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
+          update_info "${fetcher}" "${scriptArgs.upstreamUrl}" "$version" "${submodules fetcherArgs}"
+        '';
+    };
+in
+runCommand "nixpkgs-updater" { }
+  ''
+    ln -s ${nixpkgsUpdater}/bin/nixpkgs-updater-script $out
+  ''
diff --git a/pkgs/nixpkgs-updater/src-from-json.nix b/pkgs/nixpkgs-updater/src-from-json.nix
new file mode 100644
index 000000000000..d145f9e08a9a
--- /dev/null
+++ b/pkgs/nixpkgs-updater/src-from-json.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchzip
+, fetchsvn
+, fetchgit
+, fetchfossil
+, fetchcvs
+, fetchhg
+, fetchFromGitea
+, fetchFromGitHub
+, fetchFromGitLab
+, fetchFromGitiles
+, fetchFromBitbucket
+, fetchFromSavannah
+, fetchFromRepoOrCz
+, fetchFromSourcehut
+}:
+
+projectInfo:
+
+if lib.isPath projectInfo && (builtins.baseNameOf projectInfo == "info.json")
+
+then
+
+  let
+    info = lib.importJSON projectInfo;
+    projectSrc =
+      if info.fetcher == "fetchurl" then fetchurl info.fetcherArgs
+      else if info.fetcher == "fetchzip" then fetchzip info.fetcherArgs
+      else if info.fetcher == "fetchsvn" then fetchsvn info.fetcherArgs
+      else if info.fetcher == "fetchgit" then fetchgit info.fetcherArgs
+      else if info.fetcher == "fetchfossil" then fetchfossil info.fetcherArgs
+      else if info.fetcher == "fetchcvs" then fetchcvs info.fetcherArgs
+      else if info.fetcher == "fetchhg" then fetchhg info.fetcherArgs
+      else if info.fetcher == "fetchFromGitea" then fetchFromGitea info.fetcherArgs
+      else if info.fetcher == "fetchFromGitHub" then fetchFromGitHub info.fetcherArgs
+      else if info.fetcher == "fetchFromGitLab" then fetchFromGitLab info.fetcherArgs
+      else if info.fetcher == "fetchFromGitiles" then fetchFromGitiles info.fetcherArgs
+      else if info.fetcher == "fetchFromBitbucket" then fetchFromBitbucket info.fetcherArgs
+      else if info.fetcher == "fetchFromSavannah" then fetchFromSavannah info.fetcherArgs
+      else if info.fetcher == "fetchFromRepoOrCz" then fetchFromRepoOrCz info.fetcherArgs
+      else if info.fetcher == "fetchFromSourcehut" then fetchFromSourcehut info.fetcherArgs
+      else abort "Invalid fetcher: ${ info.fetcher}";
+
+  in
+  info // { src = projectSrc; }
+else
+  projectInfo
diff --git a/pkgs/nixpkgs-updater/utils.sh b/pkgs/nixpkgs-updater/utils.sh
new file mode 100644
index 000000000000..23d4736a4459
--- /dev/null
+++ b/pkgs/nixpkgs-updater/utils.sh
@@ -0,0 +1,63 @@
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
+# Get path to the info.json file. If called with
+# nix-shell maintainers/scripts/update.nix --argstr package PKG_NAME
+# returns the path in nixpkgs. If not, returns the current working directory
+info_json_path() {
+    if [ -z "${UPDATE_NIX_ATTR_PATH+x}" ]; then
+        echo "info.json"
+    else
+        nixFile=$(nix-instantiate --eval --strict -A "$UPDATE_NIX_ATTR_PATH.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+        echo "$(dirname "$nixFile")/info.json"
+    fi
+}
+
+# Input:
+#  - fetcher: fetcher name. E.g.: fetchFromGitHub, fetchgit, ...
+#  - url: Upstream URL. E.g: https://github.com/NixOS/nix
+#  - version: Version to fetch. E.g.: 1.0
+#  - submodules: Fetch submodules, true or false.
+# Output:
+#  Generates a info.json file in the current working directory
+update_info() {
+    fetcher=$1
+    url=$2
+    version=$3
+    submodules=$4
+
+    nurl_out=$(nurl --json --fetcher "$fetcher" "--submodules=$submodules" "$url" "$version")
+    info_json=$(info_json_path)
+
+    jq -n \
+        --arg fetcher "$fetcher" \
+        --argjson nurl_out "$nurl_out" \
+        --arg version "$(derivation_version "$version")" \
+        '{"fetcher": $fetcher,
+          "fetcherArgs": ($nurl_out.args),
+          "version": $version
+         }' >"$info_json"
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c21e19f859b1..e0eb10f8afb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -120,6 +120,12 @@ with pkgs;
 
   ### Nixpkgs maintainer tools
 
+  simple-pkg = callPackage ../applications/misc/simple-pkg { };
+
+  nixpkgsUpdater = callPackage ../nixpkgs-updater/default.nix { };
+
+  srcFromJSON = callPackage ../nixpkgs-updater/src-from-json.nix { };
+
   nix-generate-from-cpan = callPackage ../../maintainers/scripts/nix-generate-from-cpan.nix { };
 
   nixpkgs-lint = callPackage ../../maintainers/scripts/nixpkgs-lint.nix { };
