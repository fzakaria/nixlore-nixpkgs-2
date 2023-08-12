From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: changed runtimeId handling in hooks Made them check if the $project is an *.fsproj project or a folder with either *.csproj or *.fsproj
Date: Sat, 12 Aug 2023 06:12:59 +0000
Message-ID: <248650.patch.258a5a38e1b1@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650/commits/258a5a38e1b1da442381b5a8e74ead288af7301f
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh      | 2 +-
 .../dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh      | 3 +--
 .../dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh    | 2 +-
 3 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
index 08dbc41d0186..a06d40c89180 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
@@ -51,7 +51,7 @@ dotnetBuildHook() {
 
         for runtimeId in "${dotnetRuntimeIdsArray[@]}"; do
             local runtimeIdFlagsArray=()
-            if [[ $projectFile == *.csproj || -n ${dotnetSelfContainedBuild-} ]]; then
+            if [[ "$projectFile" =~ *.(cs|fs)proj || -n ${dotnetSelfContainedBuild-} || (-d "$projectFile" && -n "$(@findutils@/bin/find "$projectFile" -maxdepth 1 -type f -name "*.csproj" -o -name "*.fsproj" )" ) ]]; then
                 runtimeIdFlagsArray+=("--runtime" "$runtimeId")
             fi
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
index 38ded5874ad2..3c72f518b58e 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-check-hook.sh
@@ -52,10 +52,9 @@ dotnetCheckHook() {
     for projectFile in "${dotnetTestProjectFilesArray[@]-${dotnetProjectFilesArray[@]}}"; do
         for runtimeId in "${dotnetRuntimeIdsArray[@]}"; do
             local runtimeIdFlagsArray=()
-            if [[ $projectFile == *.csproj ]]; then
+             if [[ "$projectFile" =~ *.(cs|fs)proj || (-d "$projectFile" && -n "$(@findutils@/bin/find "$projectFile" -maxdepth 1 -type f -name "*.csproj" -o -name "*.fsproj" )" ) ]]; then
                 runtimeIdFlagsArray=("--runtime" "$runtimeId")
             fi
-
             LD_LIBRARY_PATH=$libraryPath \
                 dotnet test "$projectFile" \
                 -maxcpucount:"$maxCpuFlag" \
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 7b008a26d1c6..d0842d5818c0 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -44,7 +44,7 @@ dotnetInstallHook() {
 
         for runtimeId in "${dotnetRuntimeIdsArray[@]}"; do
             runtimeIdFlagsArray=()
-            if [[ $projectFile == *.csproj || -n ${dotnetSelfContainedBuild-} ]]; then
+            if [[ "$projectFile" =~ *.(cs|fs)proj || -n ${dotnetSelfContainedBuild-} || (-d "$projectFile" && -n "$(@findutils@/bin/find "$projectFile" -maxdepth 1 -type f -name "*.csproj" -o -name "*.fsproj" )" ) ]]; then
                 runtimeIdFlagsArray+=("--runtime" "$runtimeId")
             fi
 
