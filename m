From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] appimageTools: format with nixpkgs-fmt, dont use pkgs
Date: Sun, 18 Sep 2022 00:02:31 +0000
Message-ID: <191718.patch.697f0caad702@nixpkgs.nixlore.dev>
In-Reply-To: <191718@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718/commits/697f0caad70294590c8d60ea55542bbc8546c69b
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 56 +++++++++++++++----------
 1 file changed, 34 insertions(+), 22 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 6d4dbfbe421b..6b51c3c4026c 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -7,11 +7,17 @@
 , pv
 , squashfsTools
 , buildFHSUserEnv
-, pkgs
+, runCommandNoCC
+, substituteAll
 }:
 
 rec {
-  appimage-exec = pkgs.substituteAll {
+  # for compatibility, deprecated. TODO: find a clean way to add these to top-level/aliases.nix
+  extractType1 = extract;
+  extractType2 = extract;
+  wrapType1 = wrapType2;
+
+  appimage-exec = substituteAll {
     src = ./appimage-exec.sh;
     isExecutable = true;
     dir = "bin";
@@ -26,25 +32,26 @@ rec {
     ];
   };
 
-  extract = args@{ name ? "${args.pname}-${args.version}", src, ... }: pkgs.runCommand "${name}-extracted" {
-      buildInputs = [ appimage-exec ];
-    } ''
+  extract =
+    { name ? "${args.pname}-${args.version}"
+    , src
+    , ...
+    } @ args:
+    runCommandNoCC "${name}-extracted"
+      {
+        buildInputs = [ appimage-exec ];
+      } ''
       appimage-exec.sh -x $out ${src}
     '';
 
-  # for compatibility, deprecated
-  extractType1 = extract;
-  extractType2 = extract;
-  wrapType1 = wrapType2;
-
-  wrapAppImage = args@{
-    name ? "${args.pname}-${args.version}",
-    src,
-    extraPkgs,
-    meta ? {},
-    ...
-  }: buildFHSUserEnv
-    (defaultFhsEnvArgs // {
+  wrapAppImage =
+    { name ? "${args.pname}-${args.version}"
+    , src
+    , extraPkgs
+    , meta ? { }
+    , ...
+    } @ args:
+    buildFHSUserEnv (defaultFhsEnvArgs // {
       inherit name;
 
       targetPkgs = pkgs: [ appimage-exec ]
@@ -55,10 +62,15 @@ rec {
       meta = {
         sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       } // meta;
-    } // (removeAttrs args ([ "pname" "version" ] ++ (builtins.attrNames (builtins.functionArgs wrapAppImage)))));
-
-  wrapType2 = args@{ name ? "${args.pname}-${args.version}", src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
-    (args // {
+    } // (removeAttrs args ([ "pname" "version" ] ++ (lib.attrNames (builtins.functionArgs wrapAppImage)))));
+
+  wrapType2 =
+    { name ? "${args.pname}-${args.version}"
+    , src
+    , extraPkgs ? pkgs: [ ]
+    , ...
+    } @ args:
+    wrapAppImage (args // {
       inherit name extraPkgs;
       src = extract { inherit name src; };
     });
