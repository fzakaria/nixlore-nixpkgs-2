From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotnet/nuget-to-nix: fix myget API URL, print progress messages
Date: Thu, 13 Jul 2023 19:07:43 +0000
Message-ID: <243322.patch.ba428c2886f7@nixpkgs.nixlore.dev>
In-Reply-To: <243322@nixpkgs.nixlore.dev>
References: <243322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243322/commits/ba428c2886f79a8e317e142b13b3064c8589f0f1
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/nuget-to-nix/default.nix     | 2 ++
 pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh | 7 ++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index 3fdda4ac68d3..c91a84f86872 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -8,6 +8,7 @@
 , yq
 , curl
 , gnugrep
+, gnused
 , gawk
 , dotnet-sdk
 }:
@@ -24,6 +25,7 @@ runCommandLocal "nuget-to-nix" {
       yq
       curl
       gnugrep
+      gnused
       gawk
       dotnet-sdk
     ];
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 86bc4482088b..a9b083c311f8 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -21,7 +21,7 @@ excluded_list=$(realpath "${2:-/dev/null}")
 export DOTNET_NOLOGO=1
 export DOTNET_CLI_TELEMETRY_OPTOUT=1
 
-mapfile -t sources < <(dotnet nuget list source --format short | awk '/^E / { print $2 }')
+mapfile -t sources < <(dotnet nuget list source --format short | awk '/^E / { print $2 }' | sed 's|api/v2$|api/v3/index.json|')
 
 declare -A base_addresses
 
@@ -34,9 +34,14 @@ done
 echo "{ fetchNuGet }: ["
 
 cd "$pkgs"
+numPackages=$(ls | wc -l)
+i=1
 for package in *; do
+  echo "Package $package ($i / $numPackages)" >&2
+  i=$((i+1))
   cd "$package"
   for version in *; do
+    echo "  version $version" >&2
     id=$(xq -r .package.metadata.id "$version/$package".nuspec)
 
     if grep -qxF "$id.$version.nupkg" "$excluded_list"; then
