From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] substitute-all.nix: Define in terms of the `substitute` bash function
Date: Mon, 19 Jun 2023 19:31:30 +0000
Message-ID: <238636.patch.dae4ee5555c1@nixpkgs.nixlore.dev>
In-Reply-To: <238636@nixpkgs.nixlore.dev>
References: <238636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238636/commits/dae4ee5555c1a477465a864f9fa9cea921039883
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `substituteAll` bash function that was previously used substitutes
all environment variables. This can cause surprising behaviour, because
some environment variables, like `system`, and not under control of the
expression author that calls `substituteAll`.

This commit changes the nixpkgs `substituteAll` function to use
`substitute` with an explicit variable list instead. This ensures that
the only variables that will be substituted are those that the caller
specified, and not any that stdenv.mkDerivation or Nix itself
added/modified.

Partially addresses #237216.
---
 .../substitute/substitute-all.nix             | 54 ++++++++++++++++---
 .../substitute/substitute-all.sh              |  3 +-
 2 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 57b160bbe901..3edcd2754f07 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -1,12 +1,52 @@
-{ stdenvNoCC }:
+{ lib
+, stdenvNoCC
+}:
 
-args:
+/*
+  Replaces all occurrences of `@varName@` in `src`, where `varName` is an
+  attribute passed to the `substituteAll` Nix function, writing the result to a
+  file in the Nix store.
 
-# see the substituteAll in the nixpkgs documentation for usage and constaints
-stdenvNoCC.mkDerivation ({
-  name = if args ? name then args.name else baseNameOf (toString args.src);
+  Example:
+
+  # Writes a text file to the Nix store with contents "Hello, World!"
+  substituteAll {
+    src = builtins.toFile "greeting.txt" "Hello, @subject@!";
+    subject = "World";
+  }
+*/
+{ src
+, name ? baseNameOf (toString src)
+, dir ? null
+, isExecutable ? false
+, preInstall ? null
+, postInstall ? null
+, passthru ? { }
+, meta ? { }
+# The remaining arguments are the variables to replace.
+, ...
+}@args:
+
+let
+  variables = builtins.removeAttrs args [
+    "name" "src" "dir" "isExecutable" "preInstall" "postInstall"
+    "passthru" "meta"
+  ];
+
+  # { cat = "meow"; dog = "woof"; } -> [ "--subst-var-by" "cat" "meow" "--subst-var-by" "dog" "woof" ]
+  substitutions = lib.foldlAttrs
+    (acc: variable: replacement: acc ++ [ "--subst-var-by" variable replacement ])
+    []
+    variables;
+in
+
+stdenvNoCC.mkDerivation {
   builder = ./substitute-all.sh;
-  inherit (args) src;
+  inherit name src dir isExecutable preInstall postInstall passthru meta;
+
+  substitutions = lib.toShellVar "substitutions" substitutions;
+  passAsFile = [ "substitutions" ];
+
   preferLocalBuild = true;
   allowSubstitutes = false;
-} // args)
+}
diff --git a/pkgs/build-support/substitute/substitute-all.sh b/pkgs/build-support/substitute/substitute-all.sh
index ec220481fcc0..21b78160c7c4 100644
--- a/pkgs/build-support/substitute/substitute-all.sh
+++ b/pkgs/build-support/substitute/substitute-all.sh
@@ -10,7 +10,8 @@ if test -n "$dir"; then
     mkdir -p $out/$dir
 fi
 
-substituteAll $src $target
+source "$substitutionsPath"
+substitute $src $target "${substitutions[@]}"
 
 if test -n "$isExecutable"; then
     chmod +x $target
