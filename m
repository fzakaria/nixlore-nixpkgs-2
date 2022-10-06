From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.tensorrt: handle unsupported cuda versions
Date: Thu, 06 Oct 2022 19:27:09 +0000
Message-ID: <194791.patch.8b9c61d5b8f1@nixpkgs.nixlore.dev>
In-Reply-To: <194791@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791/commits/8b9c61d5b8f1b0a028b6795f99bd9e2cef969b13
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/tensorrt/extension.nix       | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
index 2c4503272785..5d80e895bd1a 100644
--- a/pkgs/development/libraries/science/math/tensorrt/extension.nix
+++ b/pkgs/development/libraries/science/math/tensorrt/extension.nix
@@ -1,4 +1,5 @@
-final: prev: let
+final: prev:
+let
 
   inherit (final) callPackage;
   inherit (prev) cudatoolkit cudaVersion lib pkgs;
@@ -8,7 +9,7 @@ final: prev: let
   buildTensorRTPackage = args:
     callPackage ./generic.nix { } args;
 
-  toUnderscore = str: lib.replaceStrings ["."] ["_"] str;
+  toUnderscore = str: lib.replaceStrings [ "." ] [ "_" ] str;
 
   majorMinorPatch = str: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion str));
 
@@ -18,14 +19,20 @@ final: prev: let
     # Return the first file that is supported. In practice there should only ever be one anyway.
     supportedFile = files: findFirst isSupported null files;
     # Supported versions with versions as keys and file as value
-    supportedVersions = filterAttrs (version: file: file !=null ) (mapAttrs (version: files: supportedFile files) tensorRTVersions);
+    supportedVersions = filterAttrs (version: file: file != null) (mapAttrs (version: files: supportedFile files) tensorRTVersions);
     # Compute versioned attribute name to be used in this package set
     computeName = version: "tensorrt_${toUnderscore version}";
     # Add all supported builds as attributes
-    allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file ["fileVersionCuda"]))) supportedVersions;
+    allBuilds = mapAttrs' (version: file: nameValuePair (computeName version) (buildTensorRTPackage (removeAttrs file [ "fileVersionCuda" ]))) supportedVersions;
     # Set the default attributes, e.g. tensorrt = tensorrt_8_4;
-    defaultBuild = { "tensorrt" = allBuilds.${computeName tensorRTDefaultVersion}; };
-  in allBuilds // defaultBuild;
+    defaultBuildName = computeName tensorRTDefaultVersion;
+    defaultBuild =
+      if
+        builtins.hasAttr defaultBuildName allBuilds then
+        { "tensorrt" = allBuilds.${defaultBuildName}; }
+      else { };
+  in
+  allBuilds // defaultBuild;
 
   tensorRTVersions = {
     "8.4.0" = [
@@ -61,4 +68,5 @@ final: prev: let
     "11.7" = "8.4.0";
   }.${cudaVersion} or "8.4.0";
 
-in tensorRTPackages
+in
+tensorRTPackages
