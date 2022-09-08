From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] build-dotnet: make passthru.packages a derivation
Date: Thu, 08 Sep 2022 13:05:43 +0000
Message-ID: <190330.patch.b7bfc942c63a@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/b7bfc942c63ae50e71d2a721234c1b15b5c0a84b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/default.nix             |  5 +----
 pkgs/development/compilers/dotnet/build-dotnet.nix     | 10 +++++++++-
 .../continuous-integration/github-runner/default.nix   | 10 ++--------
 3 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index c5e65945755f..2c4b54b9faf2 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -112,10 +112,7 @@ let
   # this contains all the nuget packages that are implictly referenced by the dotnet
   # build system. having them as separate deps allows us to avoid having to regenerate
   # a packages dependencies when the dotnet-sdk version changes
-  sdkDeps = mkNugetDeps {
-    name = "dotnet-sdk-${dotnet-sdk.version}-deps";
-    nugetDeps = dotnet-sdk.passthru.packages;
-  };
+  sdkDeps = dotnet-sdk.packages;
 
   sdkSource = mkNugetSource {
     name = "dotnet-sdk-${dotnet-sdk.version}-source";
diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 5ba9eb87d6b1..60513762cc8c 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -24,6 +24,7 @@ assert if type == "sdk" then packages != null else true;
 , testers
 , runCommand
 , writeShellScript
+, mkNugetDeps
 }:
 
 let
@@ -40,6 +41,12 @@ let
     runtime = ".NET Runtime ${version}";
     sdk = ".NET SDK ${version}";
   };
+
+  packageDeps = mkNugetDeps {
+    name = "${pname}-${version}-deps";
+    nugetDeps = packages;
+  };
+
 in
 stdenv.mkDerivation (finalAttrs: rec {
   inherit pname version;
@@ -113,7 +120,8 @@ stdenv.mkDerivation (finalAttrs: rec {
   '';
 
   passthru = rec {
-    inherit icu packages;
+    inherit icu;
+    packages = packageDeps;
 
     updateScript =
       if type != "sdk" then
diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 0bfa68e8e30a..31d009acf3df 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -27,10 +27,6 @@ let
     inherit sha256;
   };
 
-  sdkSource = linkFarmFromDrvs "nuget-sdk-packages" (
-    dotnetSdk.passthru.packages { inherit fetchNuGet; }
-  );
-
   nugetSource = linkFarmFromDrvs "nuget-packages" (
     import ./deps.nix { inherit fetchNuGet; }
   );
@@ -48,8 +44,6 @@ stdenv.mkDerivation rec {
   pname = "github-runner";
   version = "2.297.0";
 
-  inherit sdkSource;
-
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
@@ -115,7 +109,7 @@ stdenv.mkDerivation rec {
     # Restore the dependencies
     dotnet restore src/ActionsRunner.sln \
       --runtime "${runtimeId}" \
-      --source "${sdkSource}" \
+      --source "${dotnetSdk.packages}" \
       --source "${nugetSource}"
 
     runHook postConfigure
@@ -331,7 +325,7 @@ stdenv.mkDerivation rec {
       '') (lib.attrValues runtimeIds)}
 
       printf "\n* Make %s file\n" "$(basename "$deps_file")"
-      nuget-to-nix "$workdir/nuget_pkgs" "${sdkSource}" > "$deps_file"
+      nuget-to-nix "$workdir/nuget_pkgs" "${dotnetSdk.packages}" > "$deps_file"
       printf "\n* Dependency file writen to %s" "$deps_file"
     '';
   };
