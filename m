From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dotnetbuildhelpers: move to pkgs/build-support/dotnet
Date: Fri, 11 Feb 2022 15:48:56 +0000
Message-ID: <159275.patch.b2b54c980a6d@nixpkgs.nixlore.dev>
In-Reply-To: <159275@nixpkgs.nixlore.dev>
References: <159275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159275/commits/b2b54c980a6d0fe1df731e24fc2fc17aeb755efe
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../create-pkg-config-for-dll.sh              | 23 +++++++++++++++++++
 .../dotnet/dotnetbuildhelpers/default.nix     | 18 +++++++++++++++
 .../patch-fsharp-targets.sh                   | 20 ++++++++++++++++
 .../dotnetbuildhelpers/placate-nuget.sh       |  7 ++++++
 .../dotnetbuildhelpers/placate-paket.sh       |  7 ++++++
 .../remove-duplicated-dlls.sh                 | 22 ++++++++++++++++++
 .../create-pkg-config-for-dll.sh              | 23 -------------------
 .../dotnetbuildhelpers/default.nix            | 18 ---------------
 .../patch-fsharp-targets.sh                   | 20 ----------------
 .../dotnetbuildhelpers/placate-nuget.sh       |  7 ------
 .../dotnetbuildhelpers/placate-paket.sh       |  7 ------
 .../remove-duplicated-dlls.sh                 | 22 ------------------
 pkgs/top-level/all-packages.nix               |  6 ++---
 13 files changed, 100 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
 create mode 100644 pkgs/build-support/dotnet/dotnetbuildhelpers/default.nix
 create mode 100755 pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
 create mode 100644 pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
 create mode 100644 pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
 create mode 100644 pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
 delete mode 100644 pkgs/build-support/dotnetbuildhelpers/create-pkg-config-for-dll.sh
 delete mode 100644 pkgs/build-support/dotnetbuildhelpers/default.nix
 delete mode 100755 pkgs/build-support/dotnetbuildhelpers/patch-fsharp-targets.sh
 delete mode 100644 pkgs/build-support/dotnetbuildhelpers/placate-nuget.sh
 delete mode 100644 pkgs/build-support/dotnetbuildhelpers/placate-paket.sh
 delete mode 100644 pkgs/build-support/dotnetbuildhelpers/remove-duplicated-dlls.sh

diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
new file mode 100644
index 000000000000..379141704523
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/create-pkg-config-for-dll.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env bash
+
+targetDir="$1"
+dllFullPath="$2"
+
+dllVersion="$(monodis --assembly "$dllFullPath" | grep ^Version: | cut -f 2 -d : | xargs)"
+[ -z "$dllVersion" ] && echo "Defaulting dllVersion to 0.0.0" && dllVersion="0.0.0"
+dllFileName="$(basename $dllFullPath)"
+dllRootName="$(basename -s .dll $dllFileName)"
+targetPcFile="$targetDir"/"$dllRootName".pc
+
+mkdir -p "$targetDir"
+
+cat > $targetPcFile << EOF
+Libraries=$dllFullPath
+
+Name: $dllRootName
+Description: $dllRootName
+Version: $dllVersion
+Libs: -r:$dllFileName
+EOF
+
+echo "Created $targetPcFile"
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/default.nix b/pkgs/build-support/dotnet/dotnetbuildhelpers/default.nix
new file mode 100644
index 000000000000..4348832ac04c
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/default.nix
@@ -0,0 +1,18 @@
+{ runCommand, mono, pkg-config }:
+  runCommand
+    "dotnetbuildhelpers"
+    { preferLocalBuild = true; }
+    ''
+      target="$out/bin"
+      mkdir -p "$target"
+
+      for script in ${./create-pkg-config-for-dll.sh} ${./patch-fsharp-targets.sh} ${./remove-duplicated-dlls.sh} ${./placate-nuget.sh} ${./placate-paket.sh}
+      do
+        scriptName="$(basename "$script" | cut -f 2- -d -)"
+        cp -v "$script" "$target"/"$scriptName"
+        chmod 755 "$target"/"$scriptName"
+        patchShebangs "$target"/"$scriptName"
+        substituteInPlace "$target"/"$scriptName" --replace pkg-config ${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config
+        substituteInPlace "$target"/"$scriptName" --replace monodis ${mono}/bin/monodis
+      done
+    ''
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
new file mode 100755
index 000000000000..3f81cc73e801
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/patch-fsharp-targets.sh
@@ -0,0 +1,20 @@
+#!/bin/bash
+
+# Some project files look for F# targets in $(FSharpTargetsPath)
+# so it's a good idea to add something like this to your ~/.bash_profile:
+
+# export FSharpTargetsPath=$(dirname $(which fsharpc))/../lib/mono/4.0/Microsoft.FSharp.Targets
+
+# In build scripts, you would add somehting like this:
+
+# export FSharpTargetsPath="${fsharp}/lib/mono/4.0/Microsoft.FSharp.Targets"
+
+# However, some project files look for F# targets in the main Mono directory. When that happens
+# patch the project files using this script so they will look in $(FSharpTargetsPath) instead.
+
+echo "Patching F# targets in fsproj files..."
+
+find -iname \*.fsproj -print -exec \
+  sed --in-place=.bak \
+    -e 's,<FSharpTargetsPath>\([^<]*\)</FSharpTargetsPath>,<FSharpTargetsPath Condition="Exists('\'\\1\'')">\1</FSharpTargetsPath>,'g \
+    {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
new file mode 100644
index 000000000000..8a7f36522a3d
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-nuget.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env bash
+
+echo Placating Nuget in nuget.targets
+find -iname nuget.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true NUGET PLACATED BY buildDotnetPackage,g' {} \;
+
+echo Just to be sure, replacing Nuget executables by empty files.
+find . -iname nuget.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
new file mode 100644
index 000000000000..0dbf1eecbad8
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/placate-paket.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env bash
+
+echo Placating Paket in paket.targets
+find -iname paket.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true PAKET PLACATED BY buildDotnetPackage,g' {} \;
+
+echo Just to be sure, replacing Paket executables by empty files.
+find . -iname paket\*.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh b/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
new file mode 100644
index 000000000000..d8d29912c8fa
--- /dev/null
+++ b/pkgs/build-support/dotnet/dotnetbuildhelpers/remove-duplicated-dlls.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env bash
+
+IFS="
+"
+
+for dll in $(find -iname \*.dll)
+do
+    baseName="$(basename "$dll" | sed "s/.dll$//i")"
+    if pkg-config "$baseName"
+    then
+        candidateDll="$(pkg-config "$baseName" --variable=Libraries)"
+
+        if diff "$dll" "$candidateDll" >/dev/null
+        then
+            echo "$dll is identical to $candidateDll. Substituting..."
+            rm -vf "$dll"
+            ln -sv "$candidateDll" "$dll"
+        else
+            echo "$dll and $candidateDll share the same name but have different contents, leaving alone."
+        fi
+    fi
+done
diff --git a/pkgs/build-support/dotnetbuildhelpers/create-pkg-config-for-dll.sh b/pkgs/build-support/dotnetbuildhelpers/create-pkg-config-for-dll.sh
deleted file mode 100644
index 379141704523..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/create-pkg-config-for-dll.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env bash
-
-targetDir="$1"
-dllFullPath="$2"
-
-dllVersion="$(monodis --assembly "$dllFullPath" | grep ^Version: | cut -f 2 -d : | xargs)"
-[ -z "$dllVersion" ] && echo "Defaulting dllVersion to 0.0.0" && dllVersion="0.0.0"
-dllFileName="$(basename $dllFullPath)"
-dllRootName="$(basename -s .dll $dllFileName)"
-targetPcFile="$targetDir"/"$dllRootName".pc
-
-mkdir -p "$targetDir"
-
-cat > $targetPcFile << EOF
-Libraries=$dllFullPath
-
-Name: $dllRootName
-Description: $dllRootName
-Version: $dllVersion
-Libs: -r:$dllFileName
-EOF
-
-echo "Created $targetPcFile"
diff --git a/pkgs/build-support/dotnetbuildhelpers/default.nix b/pkgs/build-support/dotnetbuildhelpers/default.nix
deleted file mode 100644
index 4348832ac04c..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ runCommand, mono, pkg-config }:
-  runCommand
-    "dotnetbuildhelpers"
-    { preferLocalBuild = true; }
-    ''
-      target="$out/bin"
-      mkdir -p "$target"
-
-      for script in ${./create-pkg-config-for-dll.sh} ${./patch-fsharp-targets.sh} ${./remove-duplicated-dlls.sh} ${./placate-nuget.sh} ${./placate-paket.sh}
-      do
-        scriptName="$(basename "$script" | cut -f 2- -d -)"
-        cp -v "$script" "$target"/"$scriptName"
-        chmod 755 "$target"/"$scriptName"
-        patchShebangs "$target"/"$scriptName"
-        substituteInPlace "$target"/"$scriptName" --replace pkg-config ${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config
-        substituteInPlace "$target"/"$scriptName" --replace monodis ${mono}/bin/monodis
-      done
-    ''
diff --git a/pkgs/build-support/dotnetbuildhelpers/patch-fsharp-targets.sh b/pkgs/build-support/dotnetbuildhelpers/patch-fsharp-targets.sh
deleted file mode 100755
index 3f81cc73e801..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/patch-fsharp-targets.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-#!/bin/bash
-
-# Some project files look for F# targets in $(FSharpTargetsPath)
-# so it's a good idea to add something like this to your ~/.bash_profile:
-
-# export FSharpTargetsPath=$(dirname $(which fsharpc))/../lib/mono/4.0/Microsoft.FSharp.Targets
-
-# In build scripts, you would add somehting like this:
-
-# export FSharpTargetsPath="${fsharp}/lib/mono/4.0/Microsoft.FSharp.Targets"
-
-# However, some project files look for F# targets in the main Mono directory. When that happens
-# patch the project files using this script so they will look in $(FSharpTargetsPath) instead.
-
-echo "Patching F# targets in fsproj files..."
-
-find -iname \*.fsproj -print -exec \
-  sed --in-place=.bak \
-    -e 's,<FSharpTargetsPath>\([^<]*\)</FSharpTargetsPath>,<FSharpTargetsPath Condition="Exists('\'\\1\'')">\1</FSharpTargetsPath>,'g \
-    {} \;
diff --git a/pkgs/build-support/dotnetbuildhelpers/placate-nuget.sh b/pkgs/build-support/dotnetbuildhelpers/placate-nuget.sh
deleted file mode 100644
index 8a7f36522a3d..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/placate-nuget.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env bash
-
-echo Placating Nuget in nuget.targets
-find -iname nuget.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true NUGET PLACATED BY buildDotnetPackage,g' {} \;
-
-echo Just to be sure, replacing Nuget executables by empty files.
-find . -iname nuget.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnetbuildhelpers/placate-paket.sh b/pkgs/build-support/dotnetbuildhelpers/placate-paket.sh
deleted file mode 100644
index 0dbf1eecbad8..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/placate-paket.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-#!/usr/bin/env bash
-
-echo Placating Paket in paket.targets
-find -iname paket.targets -print -exec sed --in-place=bak -e 's,mono --runtime[^<]*,true PAKET PLACATED BY buildDotnetPackage,g' {} \;
-
-echo Just to be sure, replacing Paket executables by empty files.
-find . -iname paket\*.exe \! -size 0 -exec mv -v {} {}.bak \; -exec touch {} \;
diff --git a/pkgs/build-support/dotnetbuildhelpers/remove-duplicated-dlls.sh b/pkgs/build-support/dotnetbuildhelpers/remove-duplicated-dlls.sh
deleted file mode 100644
index d8d29912c8fa..000000000000
--- a/pkgs/build-support/dotnetbuildhelpers/remove-duplicated-dlls.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-#!/usr/bin/env bash
-
-IFS="
-"
-
-for dll in $(find -iname \*.dll)
-do
-    baseName="$(basename "$dll" | sed "s/.dll$//i")"
-    if pkg-config "$baseName"
-    then
-        candidateDll="$(pkg-config "$baseName" --variable=Libraries)"
-
-        if diff "$dll" "$candidateDll" >/dev/null
-        then
-            echo "$dll is identical to $candidateDll. Substituting..."
-            rm -vf "$dll"
-            ln -sv "$candidateDll" "$dll"
-        else
-            echo "$dll and $candidateDll share the same name but have different contents, leaving alone."
-        fi
-    fi
-done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33d15f50dac6..27df57604d9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -441,8 +441,6 @@ with pkgs;
     dotnetfx = dotnetfx40;
   };
 
-  dotnetbuildhelpers = callPackage ../build-support/dotnetbuildhelpers { };
-
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
 
   dotnet-sdk_2 = dotnetCorePackages.sdk_2_1;
@@ -655,8 +653,10 @@ with pkgs;
 
   fetchFromRepoOrCz = callPackage ../build-support/fetchrepoorcz {};
 
-  fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
   buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
+  fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
+  dotnetbuildhelpers = callPackage ../build-support/dotnet/dotnetbuildhelpers { };
+
   buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
   nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
 
