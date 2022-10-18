From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] BeatSaberModManager: install as single file
Date: Tue, 18 Oct 2022 20:49:26 +0000
Message-ID: <196648.patch.0fb17c04fe34@nixpkgs.nixlore.dev>
In-Reply-To: <196648@nixpkgs.nixlore.dev>
References: <196648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196648/commits/0fb17c04fe34ac45247d35a1e4e0521652d9c494
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-runtime-identifier.patch                  | 12 ++++++++++++
 pkgs/games/BeatSaberModManager/default.nix        | 15 ++++++++++-----
 2 files changed, 22 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/games/BeatSaberModManager/add-runtime-identifier.patch

diff --git a/pkgs/games/BeatSaberModManager/add-runtime-identifier.patch b/pkgs/games/BeatSaberModManager/add-runtime-identifier.patch
new file mode 100644
index 000000000000..0f49cc07f0a8
--- /dev/null
+++ b/pkgs/games/BeatSaberModManager/add-runtime-identifier.patch
@@ -0,0 +1,12 @@
+--- a/BeatSaberModManager/BeatSaberModManager.csproj
++++ b/BeatSaberModManager/BeatSaberModManager.csproj
+@@ -14,6 +14,7 @@
+         <EnforceCodeStyleInBuild>true</EnforceCodeStyleInBuild>
+         <GenerateDocumentationFile>true</GenerateDocumentationFile>
+         <ApplicationIcon>Resources/Icons/Icon.ico</ApplicationIcon>
++        <RuntimeIdentifier>@RuntimeIdentifier@</RuntimeIdentifier>
+     </PropertyGroup>
+ 
+     <PropertyGroup Condition="'$(Configuration)'=='Debug'">
+
+Diff finished.  Tue Oct 18 23:16:23 2022
diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
index efaa13b6a605..5f25c4d33392 100644
--- a/pkgs/games/BeatSaberModManager/default.nix
+++ b/pkgs/games/BeatSaberModManager/default.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  dotnet-sdk,
+  targetPlatform,
 
   buildDotnetModule,
   fetchFromGitHub,
@@ -22,12 +24,15 @@ buildDotnetModule rec {
     fetchSubmodules = true; # It vendors BSIPA-Linux
   };
 
-  nugetDeps = ./deps.nix;
+  # This _must_ be specified in the project file and it can only be one so
+  # obviously you wouldn't specify it as an upstream project. Typical M$.
+  patches = [ ./add-runtime-identifier.patch ];
+  postPatch = ''
+    substituteInPlace BeatSaberModManager/BeatSaberModManager.csproj \
+      --replace @RuntimeIdentifier@ "${dotnet-sdk.passthru.systemToDotnetRid targetPlatform.system}"
+  '';
 
-  dotnetInstallFlags = [
-    # FIXME It doesn't like that for some reason beyond my ability to package dotnet
-    "-p:PublishSingleFile=false"
-  ];
+  nugetDeps = ./deps.nix;
 
   runtimeDeps = [
     libX11
