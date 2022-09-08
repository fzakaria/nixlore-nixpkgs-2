From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] omnisharp-roslyn: set runtime flag instead of patching project
Date: Thu, 08 Sep 2022 13:05:44 +0000
Message-ID: <190330.patch.34433086159f@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/34433086159fc95cad3230afbb3d0abc32af9d6a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/omnisharp-roslyn/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index bd1d80ef88f7..e75f9c8ebbdb 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -30,7 +30,7 @@ let finalPackage = buildDotnetModule rec {
   ];
 
   dotnetInstallFlags = [ "--framework net6.0" ];
-  dotnetBuildFlags = [ "--framework net6.0" ];
+  dotnetBuildFlags = [ "--framework net6.0" "--no-self-contained" ];
   dotnetFlags = [
     # These flags are set by the cake build.
     "-property:PackageVersion=${version}"
@@ -39,12 +39,13 @@ let finalPackage = buildDotnetModule rec {
     "-property:InformationalVersion=${version}"
     "-property:RuntimeFrameworkVersion=${runtime_6_0.version}"
     "-property:RollForward=LatestMajor"
+    "--runtime" (dotnet-sdk.systemToDotnetRid stdenv.hostPlatform.system)
   ];
 
   postPatch = ''
     # Relax the version requirement
     substituteInPlace global.json \
-      --replace '7.0.100-preview.4.22252.9' '${sdk_6_0.version}'
+      --replace '7.0.100-preview.4.22252.9' '${dotnet-sdk.version}'
     # Patch the project files so we can compile them properly
     for project in src/OmniSharp.Http.Driver/OmniSharp.Http.Driver.csproj src/OmniSharp.LanguageServerProtocol/OmniSharp.LanguageServerProtocol.csproj src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj; do
       substituteInPlace $project \
