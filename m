From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams: use Nix-managed tools for update discovery
Date: Sat, 12 Dec 2026 19:44:31 +0000
Message-ID: <601497.patch.94f6829624bf@nixpkgs.nixlore.dev>
In-Reply-To: <601497@nixpkgs.nixlore.dev>
References: <601497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601497/commits/94f6829624bf8518ef7b147fbd6c42daaec53ca7
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.2-sol)
---
 pkgs/by-name/te/teams/package.nix | 21 ++++++++++++++++++++-
 pkgs/by-name/te/teams/update.sh   | 28 ++++++++++++++++++----------
 2 files changed, 38 insertions(+), 11 deletions(-)
 mode change 100755 => 100644 pkgs/by-name/te/teams/update.sh

diff --git a/pkgs/by-name/te/teams/package.nix b/pkgs/by-name/te/teams/package.nix
index 57eace3ced07..6363065f6269 100644
--- a/pkgs/by-name/te/teams/package.nix
+++ b/pkgs/by-name/te/teams/package.nix
@@ -5,6 +5,12 @@
   xar,
   pbzx,
   cpio,
+  writeShellApplication,
+  coreutils,
+  curl,
+  git,
+  jq,
+  nix-update,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -47,7 +53,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = [
+    (lib.getExe (writeShellApplication {
+      name = "update-teams";
+      runtimeInputs = [
+        coreutils
+        curl
+        git
+        jq
+        nix-update
+      ];
+      text = builtins.readFile ./update.sh;
+    }))
+    finalAttrs.version
+  ];
 
   meta = {
     description = "Microsoft Teams";
diff --git a/pkgs/by-name/te/teams/update.sh b/pkgs/by-name/te/teams/update.sh
old mode 100755
new mode 100644
index b17350317ca9..9fb51a16ac8e
--- a/pkgs/by-name/te/teams/update.sh
+++ b/pkgs/by-name/te/teams/update.sh
@@ -1,16 +1,24 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-update
 # shellcheck shell=bash
 
-set -euo pipefail
+current_version="${UPDATE_NIX_OLD_VERSION:-${1:?expected current Teams version}}"
+attr_path="${UPDATE_NIX_ATTR_PATH:-teams}"
+config_url="https://config.teams.microsoft.com/config/v1/MicrosoftTeams/$current_version?environment=prod&audienceGroup=general&teamsRing=general&agent=TeamsBuilds"
 
-currentVersion=$(nix eval --raw --impure --expr '(import ./. { system = "aarch64-darwin"; config.allowUnfree = true; }).teams.version')
-configUrl="https://config.teams.microsoft.com/config/v1/MicrosoftTeams/$currentVersion?environment=prod&audienceGroup=general&teamsRing=general&agent=TeamsBuilds"
 version=$(
-    curl --fail --silent --show-error --location "$configUrl" |
-        jq -er '.BuildSettings.WebView2Canary.macOS.latestVersion | select(type == "string" and test("^[0-9]+(\\.[0-9]+){3}$"))'
+  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --max-time 30 "$config_url" |
+    jq -er '.BuildSettings.WebView2Canary.macOS.latestVersion | select(type == "string" and test("^[0-9]+(\\.[0-9]+){3}$"))'
 )
 
-# The source is a fixed macOS payload. Fetch and hash it on the updater's
-# system so the updater also works on Linux.
-NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-update --version "$version" teams
+if [[ "$version" == "$current_version" ]]; then
+  exit 0
+fi
+
+if ! printf '%s\n%s\n' "$current_version" "$version" | LC_ALL=C sort --version-sort --check=quiet; then
+  printf 'Microsoft returned Teams %s, older than the pinned version %s.\n' "$version" "$current_version" >&2
+  exit 1
+fi
+
+# Fetch and hash the fixed macOS payload on the updater's system.
+export NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
+repo_root=$(git rev-parse --show-toplevel)
+exec nix-update --file "$repo_root" --version "$version" "$attr_path"
