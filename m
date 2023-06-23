From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-dotnet-module: fix projectReference
Date: Fri, 23 Jun 2023 11:57:25 +0000
Message-ID: <239352.patch.824ddfc35daa@nixpkgs.nixlore.dev>
In-Reply-To: <239352@nixpkgs.nixlore.dev>
References: <239352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239352/commits/824ddfc35daa13735a313a4251b7076277dcba44
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkNugetSource expects packages in the root of the paths passed to it.
Outputs from packNupkgs were under $out/share/, so they were being
missed.  This fixes 'dotnet-sdk.tests.console'.
---
 .../dotnet/build-dotnet-module/default.nix           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 07e62835956f..6cfde4bed36f 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -99,10 +99,10 @@ let
       else dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;
   }) dotnetConfigureHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
 
-  localDeps =
-    if (projectReferences != [ ])
-    then linkFarmFromDrvs "${name}-project-references" projectReferences
-    else null;
+  localSource = mkNugetSource {
+    name = "${name}-local-source";
+    deps = map (d: "${d}/share") projectReferences;
+  };
 
   _nugetDeps =
     if (nugetDeps != null) then
@@ -115,7 +115,7 @@ let
   dependenciesSource = mkNugetSource {
     name = "${name}-dependencies-source";
     description = "A Nuget source with the dependencies for ${name}";
-    deps = [ _nugetDeps ] ++ lib.optional (localDeps != null) localDeps;
+    deps = [ _nugetDeps ];
   };
 
   # this contains all the nuget packages that are implicitly referenced by the dotnet
@@ -132,7 +132,7 @@ let
 
   nuget-source = symlinkJoin {
     name = "${name}-nuget-source";
-    paths = [ dependenciesSource sdkSource ];
+    paths = [ sdkSource localSource dependenciesSource ];
   };
 in
 stdenvNoCC.mkDerivation (args // {
