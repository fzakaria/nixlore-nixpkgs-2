From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/78] flutter.buildFlutterApplication: Introduce a package override repository
Date: Sun, 13 Nov 2022 13:26:28 +0000
Message-ID: <201027.patch.0495725a1f8e@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/0495725a1f8e9df1ac3996459a9bb82305e69242
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Flutter packages require additional attribute values to be added to buildFlutterApplication, to add things like libraries and environment variables.

To prevent duplication in applications that use the packages, a repository of package overrides is kept. buildFlutterApplication will look for package overrides for each dependency, and apply them by calling overrideAttrs on itself.
---
 pkgs/build-support/flutter/default.nix        | 128 ++++++++++--------
 .../flutter/package-overrides/default.nix     |   4 +
 2 files changed, 74 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/compilers/flutter/package-overrides/default.nix

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 932306e86d1b..8c732c337794 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -12,6 +12,7 @@
 { pubGetScript ? "flutter pub get"
 , flutterBuildFlags ? [ ]
 , runtimeDependencies ? [ ]
+, customPackageOverrides ? { }
 , vendorHash
 , pubspecLockFile ? null
 , nativeBuildInputs ? [ ]
@@ -31,79 +32,90 @@ let
     buildDrvArgs = args;
   };
 
-in
-llvmPackages_13.stdenv.mkDerivation (finalAttrs: args // {
-  inherit flutterBuildFlags runtimeDependencies;
+  baseDerivation = llvmPackages_13.stdenv.mkDerivation (finalAttrs: args // {
+    inherit flutterBuildFlags runtimeDependencies;
 
-  outputs = [ "out" "debug" ];
+    outputs = [ "out" "debug" ];
 
-  nativeBuildInputs = [
-    makeWrapper
-    deps
-    flutter
-  ] ++ nativeBuildInputs;
+    nativeBuildInputs = [
+      makeWrapper
+      deps
+      flutter
+    ] ++ nativeBuildInputs;
 
-  configurePhase = ''
-    runHook preConfigure
+    configurePhase = ''
+      runHook preConfigure
 
-    ${flutterSetupScript}
+      ${flutterSetupScript}
 
-    runHook postConfigure
-  '';
+      runHook postConfigure
+    '';
 
-  buildPhase = ''
-    runHook preBuild
+    buildPhase = ''
+      runHook preBuild
 
-    mkdir -p build/flutter_assets/fonts
+      mkdir -p build/flutter_assets/fonts
 
-    flutter packages get --offline -v
-    flutter build linux -v --release --split-debug-info="$debug" ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") finalAttrs.flutterBuildFlags)}
+      flutter packages get --offline -v
+      flutter build linux -v --release --split-debug-info="$debug" ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") finalAttrs.flutterBuildFlags)}
 
-    runHook postBuild
-  '';
+      runHook postBuild
+    '';
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    built=build/linux/*/release/bundle
+      built=build/linux/*/release/bundle
 
-    mkdir -p $out/bin
-    mv $built $out/app
+      mkdir -p $out/bin
+      mv $built $out/app
 
-    for f in $(find $out/app -iname "*.desktop" -type f); do
-      install -D $f $out/share/applications/$(basename $f)
-    done
+      for f in $(find $out/app -iname "*.desktop" -type f); do
+        install -D $f $out/share/applications/$(basename $f)
+      done
 
-    for f in $(find $out/app -maxdepth 1 -type f); do
-      ln -s $f $out/bin/$(basename $f)
-    done
+      for f in $(find $out/app -maxdepth 1 -type f); do
+        ln -s $f $out/bin/$(basename $f)
+      done
 
-    # make *.so executable
-    find $out/app -iname "*.so" -type f -exec chmod +x {} +
+      # make *.so executable
+      find $out/app -iname "*.so" -type f -exec chmod +x {} +
 
-    # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
-    for f in $(find $out/app -executable -type f); do
-      if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also
-        echo "strip RPath of $f"
-        newrp=$(patchelf --print-rpath $f | sed -r "s|/build.*ephemeral:||g" | sed -r "s|/build.*profile:||g")
-        patchelf --set-rpath "$newrp" "$f"
-      fi
-    done
+      # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
+      for f in $(find $out/app -executable -type f); do
+        if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also
+          echo "strip RPath of $f"
+          newrp=$(patchelf --print-rpath $f | sed -r "s|/build.*ephemeral:||g" | sed -r "s|/build.*profile:||g")
+          patchelf --set-rpath "$newrp" "$f"
+        fi
+      done
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-  postFixup = ''
-    # Add runtime library dependencies to the LD_LIBRARY_PATH.
-    # For some reason, the RUNPATH of the executable is not used to load dynamic libraries in dart:ffi with DynamicLibrary.open().
-    #
-    # This could alternatively be fixed with patchelf --add-needed, but this would cause all the libraries to be opened immediately,
-    # which is not what application authors expect.
-    for f in "$out"/bin/*; do
-      wrapProgram "$f" \
-        --suffix LD_LIBRARY_PATH : '${lib.makeLibraryPath finalAttrs.runtimeDependencies}'
-    done
-
-    ${postFixup}
-  '';
-})
+    postFixup = ''
+      # Add runtime library dependencies to the LD_LIBRARY_PATH.
+      # For some reason, the RUNPATH of the executable is not used to load dynamic libraries in dart:ffi with DynamicLibrary.open().
+      #
+      # This could alternatively be fixed with patchelf --add-needed, but this would cause all the libraries to be opened immediately,
+      # which is not what application authors expect.
+      for f in "$out"/bin/*; do
+        wrapProgram "$f" \
+          --suffix LD_LIBRARY_PATH : '${lib.makeLibraryPath finalAttrs.runtimeDependencies}'
+      done
+
+      ${postFixup}
+    '';
+  });
+
+  packageOverrideRepository = (callPackage ../../development/compilers/flutter/package-overrides { }) // customPackageOverrides;
+  packages = callPackage ../dart/list-dart-deps { dart = flutter; } deps;
+  productPackages = builtins.filter (package: package.kind != "dev") packages;
+in
+builtins.foldl'
+  (prev: package:
+  if packageOverrideRepository ? ${package.name}
+  then prev.overrideAttrs packageOverrideRepository.${package.name}
+  else prev)
+  baseDerivation
+  productPackages
diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
new file mode 100644
index 000000000000..4a3fcd1cded0
--- /dev/null
+++ b/pkgs/development/compilers/flutter/package-overrides/default.nix
@@ -0,0 +1,4 @@
+{ callPackage }:
+
+{
+}
