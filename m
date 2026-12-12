From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams: 25255.703.3981.5698 -> 26304.1206.5384.1209
Date: Sat, 12 Dec 2026 19:44:30 +0000
Message-ID: <601497.patch.dddc24313836@nixpkgs.nixlore.dev>
In-Reply-To: <601497@nixpkgs.nixlore.dev>
References: <601497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601497/commits/dddc24313836450bf3cb761893e7305d5b76c612
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212194430.CcN1QIRXfkUVz6ZPvHv_XjGyvZtQ53sPc0csbJwd65w@z>

Assisted-by: OpenAI Codex (GPT-6.2-sol)
---
 pkgs/by-name/te/teams/package.nix | 66 +++++++++++++++----------------
 pkgs/by-name/te/teams/update.sh   | 16 ++++++++
 2 files changed, 49 insertions(+), 33 deletions(-)
 create mode 100755 pkgs/by-name/te/teams/update.sh

diff --git a/pkgs/by-name/te/teams/package.nix b/pkgs/by-name/te/teams/package.nix
index 22bb6711d7e8..57eace3ced07 100644
--- a/pkgs/by-name/te/teams/package.nix
+++ b/pkgs/by-name/te/teams/package.nix
@@ -1,40 +1,19 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   xar,
   pbzx,
   cpio,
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
@@ -43,21 +22,42 @@ stdenv.mkDerivation {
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
+  passthru.updateScript = ./update.sh;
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
new file mode 100755
index 000000000000..b17350317ca9
--- /dev/null
+++ b/pkgs/by-name/te/teams/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+# shellcheck shell=bash
+
+set -euo pipefail
+
+currentVersion=$(nix eval --raw --impure --expr '(import ./. { system = "aarch64-darwin"; config.allowUnfree = true; }).teams.version')
+configUrl="https://config.teams.microsoft.com/config/v1/MicrosoftTeams/$currentVersion?environment=prod&audienceGroup=general&teamsRing=general&agent=TeamsBuilds"
+version=$(
+    curl --fail --silent --show-error --location "$configUrl" |
+        jq -er '.BuildSettings.WebView2Canary.macOS.latestVersion | select(type == "string" and test("^[0-9]+(\\.[0-9]+){3}$"))'
+)
+
+# The source is a fixed macOS payload. Fetch and hash it on the updater's
+# system so the updater also works on Linux.
+NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-update --version "$version" teams
