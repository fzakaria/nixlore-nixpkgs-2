From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] appimageTools.wrapType2: add default install commands and extraInstall
Date: Sun, 18 Sep 2022 00:02:32 +0000
Message-ID: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
In-Reply-To: <191718@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718/commits/667f1e1022de7ee4aa5479e4f0e98f31af963468
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to be common for derivations using 'wrapType2' to manually
extract the contents of appimage, just so they could reference it
in 'extraInstallCommands'.

With that the risk of duplicated store paths increases, as 'wrapType2'
would call the same function the extract the appimage but with a
potential difference in arguments. It is also just needless boiletplate.

To fix this problem 'extraInstall' is introduced, which has a reference
to the extracted appimage as function argument. Much like
'buildFhsUserEnv's 'targetPkgs' does.

Default 'extraInstallCommands' are also added to automate stuff pretty
much all appimage-based derivations do manually right now:

* Remove the derivations version from the path of the installed binary.
* Install the desktop file, which is required to be bundled with any
  appimage.
---
 pkgs/build-support/appimage/default.nix | 33 +++++++++++++++++++------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 6b51c3c4026c..2b7043fb3a99 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -7,12 +7,12 @@
 , pv
 , squashfsTools
 , buildFHSUserEnv
-, runCommandNoCC
+, runCommand
 , substituteAll
 }:
 
 rec {
-  # for compatibility, deprecated. TODO: find a clean way to add these to top-level/aliases.nix
+  # for compatibility, deprecated. TODO: guard these behind config.allowAliases
   extractType1 = extract;
   extractType2 = extract;
   wrapType1 = wrapType2;
@@ -37,9 +37,9 @@ rec {
     , src
     , ...
     } @ args:
-    runCommandNoCC "${name}-extracted"
+    runCommand "${name}-extracted"
       {
-        buildInputs = [ appimage-exec ];
+        nativeBuildInputs = [ appimage-exec ];
       } ''
       appimage-exec.sh -x $out ${src}
     '';
@@ -47,12 +47,13 @@ rec {
   wrapAppImage =
     { name ? "${args.pname}-${args.version}"
     , src
-    , extraPkgs
+    , extraPkgs ? pkgs: [ ]
+    , extraInstallCommands ? ""
     , meta ? { }
     , ...
     } @ args:
     buildFHSUserEnv (defaultFhsEnvArgs // {
-      inherit name;
+      inherit name extraInstallCommands;
 
       targetPkgs = pkgs: [ appimage-exec ]
         ++ defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs pkgs;
@@ -68,11 +69,27 @@ rec {
     { name ? "${args.pname}-${args.version}"
     , src
     , extraPkgs ? pkgs: [ ]
+    , extraInstall ? extracted: ""
     , ...
     } @ args:
-    wrapAppImage (args // {
+    let
+      extracted = extract { inherit name src; };
+    in
+    wrapAppImage (removeAttrs args [ "extraInstall" ] // {
       inherit name extraPkgs;
-      src = extract { inherit name src; };
+      src = extracted;
+
+      extraInstallCommands = args.extraInstallCommands or ''
+        # Dont include the version number in the binary name. It would be better
+        # if we could do this in wrapAppImage, but that would break existing uses
+        if [ -f "$out/bin/${name}" ]; then
+          mv "$out/bin/${name}" "$out/bin/${lib.getName name}"
+        fi
+
+        # Appimages always have a desktop file, copy it to our output
+        mkdir -p $out/share/applications
+        cp ${extracted}/*.desktop $out/share/applications
+      '' + extraInstall extracted;
     });
 
   defaultFhsEnvArgs = {
