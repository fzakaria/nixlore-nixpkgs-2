From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: 25255.703.3981.5698 -> 26304.1206.5384.1209
Date: Sat, 12 Dec 2026 19:44:30 +0000
Message-ID: <601497.patch.c9df13ce4fec@nixpkgs.nixlore.dev>
In-Reply-To: <601497@nixpkgs.nixlore.dev>
References: <601497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601497/commits/c9df13ce4fec5af3a5ccbc9fd1abb5312d2cd887
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.2-sol)
---
 pkgs/by-name/te/teams/package.nix | 85 +++++++++++++++++++------------
 pkgs/by-name/te/teams/update.sh   | 24 +++++++++
 2 files changed, 76 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/te/teams/update.sh

diff --git a/pkgs/by-name/te/teams/package.nix b/pkgs/by-name/te/teams/package.nix
index 22bb6711d7e8..6363065f6269 100644
--- a/pkgs/by-name/te/teams/package.nix
+++ b/pkgs/by-name/te/teams/package.nix
@@ -1,40 +1,25 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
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
 
-let
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teams";
-  versions = {
-    darwin = "25255.703.3981.5698";
-  };
-  hashes = {
-    darwin = "sha256-p9tAvOJxoIO0d8z0qdfc4sokUNfaYKq2NtBHKOWYBM4=";
-  };
-  meta = {
-    description = "Microsoft Teams";
-    homepage = "https://teams.microsoft.com";
-    downloadPage = "https://teams.microsoft.com/downloads";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ tricktron ];
-    platforms = [
-      "aarch64-darwin"
-    ];
-    mainProgram = "teams";
-  };
-in
-stdenv.mkDerivation {
-  inherit pname meta;
-  version = versions.darwin;
+  version = "26304.1206.5384.1209";
 
   src = fetchurl {
-    url = "https://statics.teams.cdn.office.net/production-osx/${versions.darwin}/MicrosoftTeams.pkg";
-    hash = hashes.darwin;
+    url = "https://statics.teams.cdn.office.net/production-osx/${finalAttrs.version}/MicrosoftTeams.pkg";
+    hash = "sha256-UjwXOULxN134wo/pchcRMTy1ZFYlehgCU6gL8ndIvoM=";
   };
 
   nativeBuildInputs = [
@@ -43,21 +28,55 @@ stdenv.mkDerivation {
     cpio
   ];
 
+  strictDeps = true;
+  sourceRoot = ".";
   unpackPhase = ''
-    xar -xf $src
+    runHook preUnpack
+    xar -xf "$src"
+    runHook postUnpack
   '';
 
   dontPatch = true;
   dontConfigure = true;
   dontBuild = true;
+  # Preserve the vendor's Developer ID signature and notarized bundle.
+  dontFixup = true;
 
   installPhase = ''
     runHook preInstall
-    workdir=$(pwd)
-    APP_DIR=$out/Applications
-    mkdir -p $APP_DIR
-    cd $APP_DIR
-    pbzx -n "$workdir/MicrosoftTeams_app.pkg/Payload" | cpio -idm
+
+    install -d "$out/Applications" "$out/bin"
+    pbzx -n MicrosoftTeams_app.pkg/Payload | cpio -idm -D "$out/Applications"
+    test -x "$out/Applications/Microsoft Teams.app/Contents/MacOS/MSTeams"
+    ln -s "$out/Applications/Microsoft Teams.app/Contents/MacOS/MSTeams" "$out/bin/teams"
+
     runHook postInstall
   '';
-}
+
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
+
+  meta = {
+    description = "Microsoft Teams";
+    homepage = "https://teams.microsoft.com";
+    downloadPage = "https://teams.microsoft.com/downloads";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tricktron ];
+    platforms = [ "aarch64-darwin" ];
+    mainProgram = "teams";
+    mainDarwinApp = "Microsoft Teams.app";
+  };
+})
diff --git a/pkgs/by-name/te/teams/update.sh b/pkgs/by-name/te/teams/update.sh
new file mode 100644
index 000000000000..9fb51a16ac8e
--- /dev/null
+++ b/pkgs/by-name/te/teams/update.sh
@@ -0,0 +1,24 @@
+# shellcheck shell=bash
+
+current_version="${UPDATE_NIX_OLD_VERSION:-${1:?expected current Teams version}}"
+attr_path="${UPDATE_NIX_ATTR_PATH:-teams}"
+config_url="https://config.teams.microsoft.com/config/v1/MicrosoftTeams/$current_version?environment=prod&audienceGroup=general&teamsRing=general&agent=TeamsBuilds"
+
+version=$(
+  curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --max-time 30 "$config_url" |
+    jq -er '.BuildSettings.WebView2Canary.macOS.latestVersion | select(type == "string" and test("^[0-9]+(\\.[0-9]+){3}$"))'
+)
+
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
