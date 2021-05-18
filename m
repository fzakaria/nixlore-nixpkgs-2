From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup! symlinkJoin: Add support for multiple outputs
Date: Tue, 18 May 2021 15:46:25 +0000
Message-ID: <123535.patch.545d0f74df91@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/545d0f74df9116fb1db8bba8086b2153b9f8fc32
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 50 +++++++++++++------------
 pkgs/top-level/stage.nix                |  5 ++-
 2 files changed, 30 insertions(+), 25 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index d536edbc4562..7c4d63bc4f1d 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell }:
+{ lib, stdenv, stdenvNoCC, lndir, replace, runtimeShell }:
 
 rec {
 
@@ -300,8 +300,12 @@ rec {
    *     |       `-- stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
    * ...
    *
-   * # creates multiple outputs, each the result of combining the corresponding outputs of the paths
-   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "dev" ]; }
+
+   * # creates multiple outputs, where the `out` output is the result
+   * # of combining the main outputs of all packages in `paths`, and
+   * # `bin` and `dev` are the result of combining their corresponding
+   * # outputs of all packages in `paths`
+   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "bin" "dev" ]; }
    *
    * symlinkJoin and linkFarm are similar functions, but they output
    * derivations with different structure.
@@ -329,41 +333,39 @@ rec {
          }:
     let
       secondaryOutputs = builtins.filter (o: o != "out") outputs;
-      outputToPathsAttr = output: {
-        name = output + "Paths";
-        value = lib.flatten (map (p: p.${output} or []) paths);
-      };
       args = removeAttrs args_ [ "name" "postBuild" ]
         // {
           inherit preferLocalBuild allowSubstitutes;
           outputs = [ "out" ] ++ secondaryOutputs;
-          passAsFile = [ "paths" ] ++ map (o: o + "Paths") secondaryOutputs;
-        } // builtins.listToAttrs (map outputToPathsAttr secondaryOutputs);
-    in runCommand name args
+        };
+    in runCommand name args (
       ''
-        mkdir -p $out
-        for i in $(cat $pathsPath); do
-          ${lndir}/bin/lndir -silent $i $out
-        done
+        set -o errexit -o pipefail -o nounset -o errtrace
+        shopt -s inherit_errexit
 
-        for output in ${toString secondaryOutputs}; do
-          output_path=''${!output}
+        mkdir -p $out
+      '' + lib.concatMapStrings (path: ''
+        ${lndir}/bin/lndir -silent ${path} $out
+      '') paths + lib.concatMapStrings (output: ''
+          output_path=''${${output}}
           mkdir -p $output_path
-          output_paths_path_var=''${output}PathsPath
-          for i in $(cat ''${!output_paths_path_var}); do
-            ${lndir}/bin/lndir -silent $i $output_path
+        '' + lib.concatMapStrings (path: lib.optionalString (path ? ${output}) ''
+            ${lndir}/bin/lndir -silent ${path.${output}} $output_path
 
             # Replace previously propagated build outputs with our
             # main output
             if [ -e $output_path/nix-support/propagated-build-inputs ]; then
+              cat ${path.${output}}/nix-support/propagated-build-inputs <(echo) >> propagated-build-inputs
               rm $output_path/nix-support/propagated-build-inputs
-              echo "$out" >> $output_path/nix-support/propagated-build-inputs
+              ${replace}/bin/replace-literal ${path} $out propagated-build-inputs
             fi
-          done
-        done
-
+          '') paths + ''
+          if [ -e propagated-build-inputs ]; then
+            mv propagated-build-inputs $output_path/nix-support/propagated-build-inputs
+          fi
+        '') secondaryOutputs + ''
         ${postBuild}
-      '';
+      '');
 
   /*
    * Quickly create a set of symlinks to derivations.
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 931ad1f01ae9..c148a632a1cc 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -71,7 +71,10 @@ let
 
   trivialBuilders = self: super:
     import ../build-support/trivial-builders.nix {
-      inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.pkgsBuildHost.xorg) lndir;
+      inherit lib;
+      inherit (self) stdenv stdenvNoCC;
+      inherit (self.pkgsBuildHost.xorg) lndir;
+      inherit (self.pkgsBuildHost) replace;
       inherit (self) runtimeShell;
     };
 
