From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] buildDotnetPackage: move to pkgs/build-support/dotnet
Date: Fri, 11 Feb 2022 15:48:53 +0000
Message-ID: <159275.patch.8910db35eaad@nixpkgs.nixlore.dev>
In-Reply-To: <159275@nixpkgs.nixlore.dev>
References: <159275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159275/commits/8910db35eaad36300ff217d0109fec3e400521c5
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-dotnet-package/default.nix          | 116 ------------------
 .../dotnet/build-dotnet-package/default.nix   | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 117 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/build-support/build-dotnet-package/default.nix
 create mode 100644 pkgs/build-support/dotnet/build-dotnet-package/default.nix

diff --git a/pkgs/build-support/build-dotnet-package/default.nix b/pkgs/build-support/build-dotnet-package/default.nix
deleted file mode 100644
index 14446ef05e72..000000000000
--- a/pkgs/build-support/build-dotnet-package/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ stdenv, lib, makeWrapper, pkg-config, mono, dotnetbuildhelpers }:
-
-attrsOrig @
-{ pname
-, version
-, nativeBuildInputs ? []
-, xBuildFiles ? [ ]
-, xBuildFlags ? [ "/p:Configuration=Release" ]
-, outputFiles ? [ "bin/Release/*" ]
-, dllFiles ? [ "*.dll" ]
-, exeFiles ? [ "*.exe" ]
-# Additional arguments to pass to the makeWrapper function, which wraps
-# generated binaries.
-, makeWrapperArgs ? [ ]
-, ... }:
-  let
-    arrayToShell = (a: toString (map (lib.escape (lib.stringToCharacters "\\ ';$`()|<>\t") ) a));
-
-    attrs = {
-      inherit pname version;
-
-      nativeBuildInputs = [
-        pkg-config
-        makeWrapper
-        dotnetbuildhelpers
-        mono
-      ] ++ nativeBuildInputs;
-
-      configurePhase = ''
-        runHook preConfigure
-
-        [ -z "''${dontPlacateNuget-}" ] && placate-nuget.sh
-        [ -z "''${dontPlacatePaket-}" ] && placate-paket.sh
-        [ -z "''${dontPatchFSharpTargets-}" ] && patch-fsharp-targets.sh
-
-        runHook postConfigure
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-
-        echo Building dotNET packages...
-
-        # Probably needs to be moved to fsharp
-        if pkg-config FSharp.Core
-        then
-          export FSharpTargetsPath="$(dirname $(pkg-config FSharp.Core --variable=Libraries))/Microsoft.FSharp.Targets"
-        fi
-
-        ran=""
-        for xBuildFile in ${arrayToShell xBuildFiles} ''${xBuildFilesExtra}
-        do
-          ran="yes"
-          xbuild ${arrayToShell xBuildFlags} ''${xBuildFlagsArray} $xBuildFile
-        done
-
-        [ -z "$ran" ] && xbuild ${arrayToShell xBuildFlags} ''${xBuildFlagsArray}
-
-        runHook postBuild
-      '';
-
-      dontStrip = true;
-
-      installPhase = ''
-        runHook preInstall
-
-        target="$out/lib/dotnet/${pname}"
-        mkdir -p "$target"
-
-        cp -rv ${arrayToShell outputFiles} "''${outputFilesArray[@]}" "$target"
-
-        if [ -z "''${dontRemoveDuplicatedDlls-}" ]
-        then
-          pushd "$out"
-          remove-duplicated-dlls.sh
-          popd
-        fi
-
-        set -f
-        for dllPattern in ${arrayToShell dllFiles} ''${dllFilesArray[@]}
-        do
-          set +f
-          for dll in "$target"/$dllPattern
-          do
-            [ -f "$dll" ] || continue
-            if pkg-config $(basename -s .dll "$dll")
-            then
-              echo "$dll already exported by a buildInputs, not re-exporting"
-            else
-              create-pkg-config-for-dll.sh "$out/lib/pkgconfig" "$dll"
-            fi
-          done
-        done
-
-        set -f
-        for exePattern in ${arrayToShell exeFiles} ''${exeFilesArray[@]}
-        do
-          set +f
-          for exe in "$target"/$exePattern
-          do
-            [ -f "$exe" ] || continue
-            mkdir -p "$out"/bin
-            commandName="$(basename -s .exe "$(echo "$exe" | tr "[A-Z]" "[a-z]")")"
-            makeWrapper \
-              "${mono}/bin/mono" \
-              "$out"/bin/"$commandName" \
-              --add-flags "\"$exe\"" \
-              ''${makeWrapperArgs}
-          done
-        done
-
-        runHook postInstall
-      '';
-    };
-  in
-    stdenv.mkDerivation (attrs // (builtins.removeAttrs attrsOrig [ "nativeBuildInputs" ] ))
diff --git a/pkgs/build-support/dotnet/build-dotnet-package/default.nix b/pkgs/build-support/dotnet/build-dotnet-package/default.nix
new file mode 100644
index 000000000000..14446ef05e72
--- /dev/null
+++ b/pkgs/build-support/dotnet/build-dotnet-package/default.nix
@@ -0,0 +1,116 @@
+{ stdenv, lib, makeWrapper, pkg-config, mono, dotnetbuildhelpers }:
+
+attrsOrig @
+{ pname
+, version
+, nativeBuildInputs ? []
+, xBuildFiles ? [ ]
+, xBuildFlags ? [ "/p:Configuration=Release" ]
+, outputFiles ? [ "bin/Release/*" ]
+, dllFiles ? [ "*.dll" ]
+, exeFiles ? [ "*.exe" ]
+# Additional arguments to pass to the makeWrapper function, which wraps
+# generated binaries.
+, makeWrapperArgs ? [ ]
+, ... }:
+  let
+    arrayToShell = (a: toString (map (lib.escape (lib.stringToCharacters "\\ ';$`()|<>\t") ) a));
+
+    attrs = {
+      inherit pname version;
+
+      nativeBuildInputs = [
+        pkg-config
+        makeWrapper
+        dotnetbuildhelpers
+        mono
+      ] ++ nativeBuildInputs;
+
+      configurePhase = ''
+        runHook preConfigure
+
+        [ -z "''${dontPlacateNuget-}" ] && placate-nuget.sh
+        [ -z "''${dontPlacatePaket-}" ] && placate-paket.sh
+        [ -z "''${dontPatchFSharpTargets-}" ] && patch-fsharp-targets.sh
+
+        runHook postConfigure
+      '';
+
+      buildPhase = ''
+        runHook preBuild
+
+        echo Building dotNET packages...
+
+        # Probably needs to be moved to fsharp
+        if pkg-config FSharp.Core
+        then
+          export FSharpTargetsPath="$(dirname $(pkg-config FSharp.Core --variable=Libraries))/Microsoft.FSharp.Targets"
+        fi
+
+        ran=""
+        for xBuildFile in ${arrayToShell xBuildFiles} ''${xBuildFilesExtra}
+        do
+          ran="yes"
+          xbuild ${arrayToShell xBuildFlags} ''${xBuildFlagsArray} $xBuildFile
+        done
+
+        [ -z "$ran" ] && xbuild ${arrayToShell xBuildFlags} ''${xBuildFlagsArray}
+
+        runHook postBuild
+      '';
+
+      dontStrip = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        target="$out/lib/dotnet/${pname}"
+        mkdir -p "$target"
+
+        cp -rv ${arrayToShell outputFiles} "''${outputFilesArray[@]}" "$target"
+
+        if [ -z "''${dontRemoveDuplicatedDlls-}" ]
+        then
+          pushd "$out"
+          remove-duplicated-dlls.sh
+          popd
+        fi
+
+        set -f
+        for dllPattern in ${arrayToShell dllFiles} ''${dllFilesArray[@]}
+        do
+          set +f
+          for dll in "$target"/$dllPattern
+          do
+            [ -f "$dll" ] || continue
+            if pkg-config $(basename -s .dll "$dll")
+            then
+              echo "$dll already exported by a buildInputs, not re-exporting"
+            else
+              create-pkg-config-for-dll.sh "$out/lib/pkgconfig" "$dll"
+            fi
+          done
+        done
+
+        set -f
+        for exePattern in ${arrayToShell exeFiles} ''${exeFilesArray[@]}
+        do
+          set +f
+          for exe in "$target"/$exePattern
+          do
+            [ -f "$exe" ] || continue
+            mkdir -p "$out"/bin
+            commandName="$(basename -s .exe "$(echo "$exe" | tr "[A-Z]" "[a-z]")")"
+            makeWrapper \
+              "${mono}/bin/mono" \
+              "$out"/bin/"$commandName" \
+              --add-flags "\"$exe\"" \
+              ''${makeWrapperArgs}
+          done
+        done
+
+        runHook postInstall
+      '';
+    };
+  in
+    stdenv.mkDerivation (attrs // (builtins.removeAttrs attrsOrig [ "nativeBuildInputs" ] ))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea9f7d574270..cd2c060002e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -656,7 +656,7 @@ with pkgs;
   fetchFromRepoOrCz = callPackage ../build-support/fetchrepoorcz {};
 
   fetchNuGet = callPackage ../build-support/fetchnuget { };
-  buildDotnetPackage = callPackage ../build-support/build-dotnet-package { };
+  buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/nuget-to-nix { };
 
