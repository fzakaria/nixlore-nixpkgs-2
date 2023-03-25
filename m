From: "Lev" <3114081+ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] writeArgbashShellApplication: init
Date: Sat, 25 Mar 2023 22:17:54 +0000
Message-ID: <223144.patch.87b8b68b444a@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144/commits/87b8b68b444a81fca9fa27b1a07074f38b9cd278
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a trivial builder for shell applications that use arbash for generating cli argument parsers.
---
 .../trivial-builders/default.nix              | 58 ++++++++++++++++++-
 pkgs/top-level/stage.nix                      |  2 +-
 2 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 871f9722a4a2..318eb7e1271c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, haskell }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, haskell, argbash }:
 
 let
   inherit (lib)
@@ -361,6 +361,62 @@ rec {
         ''
         else checkPhase;
     };
+  /*
+    Similar to writeShellApplication but runs the provided text through argbash
+    to generate an options parser before using writeShellApplication under the hood.
+
+    Example:
+
+    Writes my-file to /nix/store/<store path>/bin/my-file and makes executable.
+
+    > my-file --help
+    A cow greets you from an argbash-generated, nix-packaged script.
+    Usage: my-file [-n|--name <arg>] [-h|--help]
+      -n, --name: The name to greet (default: 'Lev')
+      -h, --help: Prints help
+
+    writeShellApplication {
+      name = "my-file";
+      runtimeInputs = [ cowsay ];
+      text = ''
+        # ARG_OPTIONAL_SINGLE([name], [n], [The name to greet], [Lev])
+        # ARG_HELP([A cow greets you from an argbash-generated, nix-packaged script.])
+        # ARGBASH_GO
+        # [ <-- needed because of Argbash
+
+        cowsay "Hello, $_arg_name!"
+
+        # ] <-- needed because of Argbash
+       '';
+    }
+
+  */
+  writeArgbashShellApplication =
+    { name
+    , text
+    , runtimeInputs ? [ ]
+    , checkPhase ? null
+    }:
+    let
+      templateFile = builtins.toFile "templateSource.m4" text;
+      argbashedText = runCommandLocal "${name}-argbashed"
+        {
+          buildInputs = [ argbash ];
+        } ''
+        # Run argbash on the input
+        argbash -o "argbashed-script.sh" "${templateFile}"
+
+        # Copy the output script to the $out directory
+        mkdir -p $out
+        cp "argbashed-script.sh" "$out/argbashed-script.sh"
+      '';
+    in
+    writeShellApplication {
+      inherit name;
+      inherit runtimeInputs;
+      inherit checkPhase;
+      text = builtins.readFile "${argbashedText}/argbashed-script.sh";
+    };
 
   # Create a C binary
   writeCBin = name: code:
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3886ae04e492..3dafadeb38af 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -104,7 +104,7 @@ let
     import ../build-support/trivial-builders {
       inherit lib;
       inherit (self) runtimeShell stdenv stdenvNoCC haskell;
-      inherit (self.pkgsBuildHost) shellcheck;
+      inherit (self.pkgsBuildHost) shellcheck argbash;
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
 
