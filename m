From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Thu, 08 Dec 2022 17:09:31 +0000
Message-ID: <194276.rc1043598095@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1043023975@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1043023975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1043598095
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -90,6 +89,7 @@ let
>  
>    inherit (callPackage ./hooks {
>      inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
> +    runtimeId = dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;

I made this change:
```diff
commit 18847999cad9611178d086b8d53877877a2cbd2f
Author: David McFarland <corngood@gmail.com>
Date:   Thu Dec 8 12:40:10 2022 -0400

    fixup! build-dotnet-module: restore for current runtime by default

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index e297bd3bbcd..273dbd35ff7 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -59,6 +59,9 @@
   # Libraries that need to be available at runtime should be passed through this.
   # These get wrapped into `LD_LIBRARY_PATH`.
 , runtimeDeps ? [ ]
+  # The dotnet runtime ID. If null, fetch-deps will gather dependencies for all
+  # platforms in meta.platforms which are supported by the sdk.
+, runtimeId ? null
 
   # Tests to disable. This gets passed to `dotnet test --filter "FullyQualifiedName!={}"`, to ensure compatibility with all frameworks.
   # See https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-test#filter-option-details for more details.
@@ -90,7 +93,10 @@ let
 
   inherit (callPackage ./hooks {
     inherit dotnet-sdk dotnet-test-sdk disabledTests nuget-source dotnet-runtime runtimeDeps buildType;
-    runtimeId = dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;
+    runtimeId =
+      if runtimeId != null
+      then [ runtimeId ]
+      else dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;
   }) dotnetConfigureHook dotnetBuildHook dotnetCheckHook dotnetInstallHook dotnetFixupHook;
 
   localDeps =
@@ -158,7 +164,10 @@ stdenvNoCC.mkDerivation (args // {
     fetch-deps =
       let
         flags = dotnetFlags ++ dotnetRestoreFlags;
-        runtimeIds = map (system: dotnetCorePackages.systemToDotnetRid system) platforms;
+        runtimeIds =
+          if runtimeId != null
+          then [ runtimeId ]
+          else map (system: dotnetCorePackages.systemToDotnetRid system) platforms;
       in
       writeShellScript "fetch-${pname}-deps" ''
         set -euo pipefail
```
I was able to fetch-deps and build a dotnet package on linux using `runtimeId = "win-x64"`.

One potential problem with this is that you can't specify multiple RIDs to restore in fetch-deps.  Is that a problem for you?

If you have any examples of how you use this, I could make some tests.
