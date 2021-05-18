From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] symlinkJoin: Add support for multiple outputs
Date: Tue, 18 May 2021 15:46:22 +0000
Message-ID: <123535.patch.866a8a822337@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535/commits/866a8a8223370864f32d2d19166b0d78ed13aa48
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `symlinkJoin` only cared about the main output of its
inputs. This makes it possible to specify which outputs we want to
link through the `outputs` parameter; if it's customized,
`symlinkJoin` will produce multiple outputs, each one the result of
combining the corresponding outputs of the packages listed in `paths`.
---
 pkgs/build-support/trivial-builders.nix | 30 +++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 0bf67d21b3be..163c21050f64 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -300,6 +300,9 @@ rec {
    *     |       `-- stack.fish -> /nix/store/6lzdpxshx78281vy056lbk553ijsdr44-stack-2.1.3.1/share/fish/vendor_completions.d/stack.fish
    * ...
    *
+   * # creates multiple outputs, each the result of combining the corresponding outputs of the paths
+   * symlinkJoin { name = "multiexample"; paths = [ pkgs.libpng pkgs.openssl ]; outputs = [ "out" "dev" ]; }
+   *
    * symlinkJoin and linkFarm are similar functions, but they output
    * derivations with different structure.
    *
@@ -318,23 +321,46 @@ rec {
   symlinkJoin =
     args_@{ name
          , paths
+         , outputs ? [ "out" ]
          , preferLocalBuild ? true
          , allowSubstitutes ? false
          , postBuild ? ""
          , ...
          }:
     let
+      secondaryOutputs = builtins.filter (o: o != "out") outputs;
+      outputToPathsAttr = output: {
+        name = output + "Paths";
+        value = lib.flatten (map (p: p.${output} or []) paths);
+      };
       args = removeAttrs args_ [ "name" "postBuild" ]
         // {
           inherit preferLocalBuild allowSubstitutes;
-          passAsFile = [ "paths" ];
-        }; # pass the defaults
+          outputs = [ "out" ] ++ secondaryOutputs;
+          passAsFile = [ "paths" ] ++ map (o: o + "Paths") secondaryOutputs;
+        } // builtins.listToAttrs (map outputToPathsAttr secondaryOutputs);
     in runCommand name args
       ''
         mkdir -p $out
         for i in $(cat $pathsPath); do
           ${lndir}/bin/lndir -silent $i $out
         done
+
+        for output in ${toString secondaryOutputs}; do
+          eval output_path=\$$output
+          mkdir -p $output_path
+          for i in $(eval cat \$${output}PathsPath); do
+            ${lndir}/bin/lndir -silent $i $output_path
+
+            # Replace previously propagated build outputs with our
+            # main output
+            if [ -e $output_path/nix-support/propagated-build-inputs ]; then
+              rm $output_path/nix-support/propagated-build-inputs
+              echo "$out" >> $output_path/nix-support/propagated-build-inputs
+            fi
+          done
+        done
+
         ${postBuild}
       '';
 
