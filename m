From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 27 May 2023 07:05:47 +0000
Message-ID: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
In-Reply-To: <234367@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367/commits/07c91341fd6e5f2ca8d0a6d62e6d0e1ecc94283d
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/mkshell/default.nix | 59 +++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index 3517e949f67a..9c3e40371520 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildEnv }:
+{ lib, stdenv, buildEnv, buildPackages }:
 
 # A special kind of derivation that is only meant to be consumed by the
 # nix-shell.
@@ -28,18 +28,63 @@ let
     "propagatedNativeBuildInputs"
     "shellHook"
   ];
+
+  merged = {
+    buildInputs = mergeInputs "buildInputs";
+    nativeBuildInputs = packages ++ (mergeInputs "nativeBuildInputs");
+    propagatedBuildInputs = mergeInputs "propagatedBuildInputs";
+    propagatedNativeBuildInputs = mergeInputs "propagatedNativeBuildInputs";
+  };
+
+  docPathShellHook = let
+    unwrapCC = pkg: if pkg ? cc then unwrapCC pkg.cc else pkg;
+    docInputs = builtins.concatLists (builtins.attrValues merged)
+                # grab the unwrapped cc, as wrappers may or may not
+                # retain doc outputs
+                ++ (lib.optional (stdenv ? cc) (unwrapCC stdenv.cc))
+                ++ stdenv.defaultBuildInputs ++ stdenv.defaultNativeBuildInputs
+                ++ stdenv.initialPath;
+    docDrvs = lib.unique (builtins.filter lib.isDerivation docInputs);
+    docPaths = type: lib.pipe docDrvs [
+      (map (lib.getOutput type))
+      (map (out: builtins.toPath "${out}/share/${type}"))
+      (builtins.filter builtins.pathExists)
+    ];
+    infoPaths = docPaths "info";
+    manPaths = docPaths "man";
+
+    # some packages neglect to build an info dir file
+    infoDirAddenda = stdenv.mkDerivation {
+      inherit (stdenv) system;
+      name = "${name}-info-dir-addenda";
+      passAsFile = ["buildCommand"];
+      buildCommand = ''
+        shopt -s nullglob
+        mkdir -p $out/share/info
+        for path in ${builtins.concatStringsSep " " infoPaths}; do
+          [[ -s $path/dir ]] && continue || :
+          for file in $path/*.info{,.gz}; do
+            ${buildPackages.texinfo}/bin/install-info $file $out/share/info/dir
+          done
+        done
+      '';
+    };
+  in ''
+    export INFOPATH=${builtins.concatStringsSep ":" (infoPaths ++ [(builtins.toPath "${infoDirAddenda}/share/info")])}:$INFOPATH
+    export MANPATH=${builtins.concatStringsSep ":" manPaths}:$MANPATH
+  '';
 in
 
 stdenv.mkDerivation ({
   inherit name;
 
-  buildInputs = mergeInputs "buildInputs";
-  nativeBuildInputs = packages ++ (mergeInputs "nativeBuildInputs");
-  propagatedBuildInputs = mergeInputs "propagatedBuildInputs";
-  propagatedNativeBuildInputs = mergeInputs "propagatedNativeBuildInputs";
+  inherit (merged)
+    buildInputs nativeBuildInputs
+    propagatedBuildInputs propagatedNativeBuildInputs;
 
-  shellHook = lib.concatStringsSep "\n" (lib.catAttrs "shellHook"
-    (lib.reverseList inputsFrom ++ [ attrs ]));
+  shellHook = lib.concatStringsSep "\n" ((lib.catAttrs "shellHook"
+    (lib.reverseList inputsFrom ++ [ attrs ]))
+  ++ [docPathShellHook]);
 
   phases = [ "buildPhase" ];
 
