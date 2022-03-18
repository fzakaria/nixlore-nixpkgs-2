From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: dont set dotnet env vars in update scripts
Date: Fri, 18 Mar 2022 12:14:05 +0000
Message-ID: <164702.patch.95fd7b74e761@nixpkgs.nixlore.dev>
In-Reply-To: <164702@nixpkgs.nixlore.dev>
References: <164702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164702/commits/95fd7b74e7618bdcf6b8531853a1eae24074588d
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These already get set in dotnets setup hook.
---
 pkgs/applications/blockchains/nbxplorer/util/create-deps.sh    | 2 +-
 pkgs/applications/emulators/ryujinx/updater.sh                 | 2 +-
 pkgs/applications/misc/ArchiSteamFarm/updater.sh               | 3 ---
 .../dotnet-modules/python-language-server/updater.sh           | 3 ---
 pkgs/games/osu-lazer/update.sh                                 | 3 ---
 pkgs/servers/jackett/updater.sh                                | 3 ---
 pkgs/servers/jellyfin/update.sh                                | 3 ---
 pkgs/servers/web-apps/baget/updater.sh                         | 3 ---
 pkgs/tools/X11/opentabletdriver/update.sh                      | 3 ---
 9 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh b/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh
index 2d3f41f25866..6756f94b9cfb 100755
--- a/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh
+++ b/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh
@@ -20,7 +20,7 @@ chmod -R +w "$tmpdir"
 pushd "$tmpdir" > /dev/null
 mkdir home
 echo "Running dotnet restore for $sln"
-HOME=home DOTNET_CLI_TELEMETRY_OPTOUT=1 \
+HOME=home \
   dotnet restore $customFlags -v normal --no-cache "$sln" > restore_log
 
 echo "{ fetchNuGet }: [" > "$depsFile"
diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
index 9c2f69e606ca..646354a58b59 100755
--- a/pkgs/applications/emulators/ryujinx/updater.sh
+++ b/pkgs/applications/emulators/ryujinx/updater.sh
@@ -51,7 +51,7 @@ chmod -R +w "$SRC"
 pushd "$SRC"
 
 mkdir nuget_tmp.packages
-DOTNET_CLI_TELEMETRY_OPTOUT=1 dotnet restore Ryujinx.sln --packages nuget_tmp.packages
+dotnet restore Ryujinx.sln --packages nuget_tmp.packages
 
 nuget-to-nix ./nuget_tmp.packages >"$DEPS_FILE"
 
diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
index 1de4d6dbfd11..4cdc4fe9ad5b 100755
--- a/pkgs/applications/misc/ArchiSteamFarm/updater.sh
+++ b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
@@ -23,9 +23,6 @@ chmod -R +w "$src"
 
 pushd "$src"
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 for i in $platforms; do
   nix-shell -p dotnet-sdk_6 --argstr system $i --run "
      mkdir ./nuget_pkgs-$i
diff --git a/pkgs/development/dotnet-modules/python-language-server/updater.sh b/pkgs/development/dotnet-modules/python-language-server/updater.sh
index 3e82ad842132..1ea65e309ce2 100755
--- a/pkgs/development/dotnet-modules/python-language-server/updater.sh
+++ b/pkgs/development/dotnet-modules/python-language-server/updater.sh
@@ -28,9 +28,6 @@ chmod -R +w "$src"
 
 pushd "$src"
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 mkdir ./nuget_pkgs
 dotnet restore src/LanguageServer/Impl/Microsoft.Python.LanguageServer.csproj --packages ./nuget_pkgs
 
diff --git a/pkgs/games/osu-lazer/update.sh b/pkgs/games/osu-lazer/update.sh
index 21f9eb80f452..2fe30ebec143 100755
--- a/pkgs/games/osu-lazer/update.sh
+++ b/pkgs/games/osu-lazer/update.sh
@@ -22,9 +22,6 @@ chmod -R +w "$src"
 
 pushd "$src"
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 mkdir ./nuget_tmp.packages
 dotnet restore osu.Desktop --packages ./nuget_tmp.packages --runtime linux-x64
 
diff --git a/pkgs/servers/jackett/updater.sh b/pkgs/servers/jackett/updater.sh
index 9de6ae3ef46a..669282abfe77 100755
--- a/pkgs/servers/jackett/updater.sh
+++ b/pkgs/servers/jackett/updater.sh
@@ -22,9 +22,6 @@ chmod -R +w "$src"
 
 pushd "$src"
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 mkdir ./nuget_pkgs
 
 for project in src/Jackett.Server/Jackett.Server.csproj src/Jackett.Test/Jackett.Test.csproj; do
diff --git a/pkgs/servers/jellyfin/update.sh b/pkgs/servers/jellyfin/update.sh
index a725dc08fc98..1c41236d58f9 100755
--- a/pkgs/servers/jellyfin/update.sh
+++ b/pkgs/servers/jellyfin/update.sh
@@ -3,9 +3,6 @@
 
 set -euo pipefail
 
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-export DOTNET_NOLOGO=1
-
 latestVersion="$(curl -s "https://api.github.com/repos/jellyfin/jellyfin/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; jellyfin.version or (lib.getVersion jellyfin)" | tr -d '"')
 
diff --git a/pkgs/servers/web-apps/baget/updater.sh b/pkgs/servers/web-apps/baget/updater.sh
index 60f780e2a805..01be95f0acba 100755
--- a/pkgs/servers/web-apps/baget/updater.sh
+++ b/pkgs/servers/web-apps/baget/updater.sh
@@ -31,9 +31,6 @@ chmod -R +w "$src"
 
 pushd "$src"
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 mkdir ./nuget_pkgs
 dotnet restore src/BaGet/BaGet.csproj --packages ./nuget_pkgs
 
diff --git a/pkgs/tools/X11/opentabletdriver/update.sh b/pkgs/tools/X11/opentabletdriver/update.sh
index 1524a9950166..0c36b532a844 100755
--- a/pkgs/tools/X11/opentabletdriver/update.sh
+++ b/pkgs/tools/X11/opentabletdriver/update.sh
@@ -31,9 +31,6 @@ chmod -R +w "$src"
 pushd "$src"
 trap "rm -rf $src" EXIT
 
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
 mkdir ./nuget_pkgs
 for project in OpenTabletDriver.{Console,Daemon,UX.Gtk,Tests}; do
   dotnet restore $project --packages ./nuget_pkgs
