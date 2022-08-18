From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] omnisharp-roslyn: migrate lockfile generation to fetch-deps
Date: Thu, 18 Aug 2022 23:01:31 +0000
Message-ID: <187359.patch.f5ede4745bc1@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359/commits/f5ede4745bc1177dc2ee7c83d559bda9026aea54
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/omnisharp-roslyn/default.nix        |  1 -
 .../tools/omnisharp-roslyn/updater.sh         | 48 +------------------
 2 files changed, 2 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index 871ba6d2ab92..31d0b5343569 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -75,7 +75,6 @@ buildDotnetModule rec {
   meta = with lib; {
     description = "OmniSharp based on roslyn workspaces";
     homepage = "https://github.com/OmniSharp/omnisharp-roslyn";
-    platforms = platforms.unix;
     sourceProvenance = with sourceTypes; [
       fromSource
       binaryNativeCode # dependencies
diff --git a/pkgs/development/tools/omnisharp-roslyn/updater.sh b/pkgs/development/tools/omnisharp-roslyn/updater.sh
index 4f4d910302b9..1007c77fe2f3 100755
--- a/pkgs/development/tools/omnisharp-roslyn/updater.sh
+++ b/pkgs/development/tools/omnisharp-roslyn/updater.sh
@@ -1,19 +1,8 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix
+#! nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 # shellcheck shell=bash
 
-# WARNING: you need BOTH .NET 7 and 6 to run this script (and they must be on your path
-# using dotnetCorePackages.combinePackages).
-
 set -euo pipefail
-SDK7_VERSION=$(dotnet --version)
-
-replaceInPlace(){
-    local contents
-    contents=$(cat "$1")
-    contents=${contents//$2/$3}
-    echo "$contents">"$1"
-}
 
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
@@ -29,38 +18,5 @@ fi
 
 cd ../../../..
 update-source-version omnisharp-roslyn "${new_version//v}"
-store_src="$(nix-build . -A omnisharp-roslyn.src --no-out-link)"
-src="$(mktemp -d /tmp/omnisharp-roslyn-src.XXX)"
-
-cp -rT "$store_src" "$src"
-chmod -R +w "$src"
-trap 'rm -r "$src"' EXIT
-
-pushd "$src"
-
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
-mkdir ./nuget_pkgs
-
-replaceInPlace global.json '7.0.100-preview.4.22252.9' "$SDK7_VERSION"
-
-# This is only needed for restore as we'll build for the runtime that is compiling the code in the nix build.
-for project in src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj src/OmniSharp.LanguageServerProtocol/OmniSharp.LanguageServerProtocol.csproj; do
-    replaceInPlace $project \
-        '<RuntimeIdentifiers>win7-x64;win7-x86;win10-arm64</RuntimeIdentifiers>' \
-        '<RuntimeIdentifiers>linux-x64;linux-arm64;osx-x64;osx-arm64</RuntimeIdentifiers>'
-done
-
-for project in src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj; do
-  dotnet restore "$project" \
-    --packages ./nuget_pkgs \
-    -property:PackageVersion="${new_version//v}" \
-    -property:AssemblyVersion="${new_version//v}".0 \
-    -property:FileVersion="${new_version//v}".0 \
-    -property:InformationalVersion="${new_version//v}" \
-    -property:RuntimeFrameworkVersion=6.0.0-preview.7.21317.1 \
-    -property:RollForward=LatestMajor
-done
 
-nuget-to-nix ./nuget_pkgs > "$deps_file"
+$(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link) "$deps_file"
