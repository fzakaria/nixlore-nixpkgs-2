From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] writeTextFile: support in derivationArgs pre/postInstall and installCheckPhase
Date: Wed, 12 Jul 2023 08:12:04 +0000
Message-ID: <243023.patch.ca28f8aa2952@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/ca28f8aa2952c8fbf96fcfbdddfe0230a37b5364
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support preInstall and postInstall in derivationArgs to specify commands
to run before/after target text file generation ("installation").

Support doInstallCheck and installCheckPhase in derivationArgs to check
the generated file.

Keep backward compatibility to checkPhase while print out warning
messages.

The same changes are applied to writeShellApplication, which is built on
top of writeTextFile. In addition, writeShellApplication now run
preInstallCheck/postInstallCheck hooks instead of preCheck/postCheck
hooks at the beginning and the end of the tests.
---
 .../trivial-build-helpers.chapter.md          |  18 +--
 .../manual/release-notes/rl-2405.section.md   |   8 ++
 .../trivial-builders/default.nix              | 114 ++++++++++++------
 .../test/write-shell-script.nix               |   2 +-
 .../trivial-builders/test/write-text-file.nix |   7 +-
 .../test/writeShellApplication.nix            |  23 +++-
 6 files changed, 118 insertions(+), 54 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 4f2754903f9b..4827e676afa9 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -226,12 +226,6 @@ Write a text file to the Nix store.
 
   Default: `""`
 
-`checkPhase` (String, _optional_)
-
-: Commands to run after generating the file.
-
-  Default: `""`
-
 `meta` (Attribute set, _optional_)
 
 : Additional metadata for the derivation.
@@ -262,6 +256,10 @@ Write a text file to the Nix store.
 
 : Extra arguments to pass to the underlying call to `stdenv.mkDerivation`.
 
+  Pass `preInstall`/`postInstall` to run commands before/after generating the file, or `installCheckPhase` to test the generated file.
+
+  `doInstallCheck` defaults to `true`. Disable the test commands by setting it to `false`.
+
   Default: `{}`
 
 The resulting store path will include some variation of the name, and it will be a file unless `destination` is used, in which case it will be a directory.
@@ -281,9 +279,11 @@ writeTextFile {
   '';
   executable = true;
   destination = "/some/subpath/my-cool-script";
-  checkPhase = ''
-    ${pkgs.shellcheck}/bin/shellcheck $out/some/subpath/my-cool-script
-  '';
+  derivationArgs = {
+    installCheckPhase = ''
+      ${pkgs.shellcheck}/bin/shellcheck $out/some/subpath/my-cool-script
+    '';
+  };
   meta = {
     license = pkgs.lib.licenses.cc0;
   };
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 447dff9586d9..ffed5d294cd2 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -228,6 +228,14 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   The list in `nixos/modules/virtualisation/amazon-ec2-amis.nix` will stop
   being updated and will be removed in the future.
 
+- Change `writeTextFile`'s input arguments as follows:
+  - Support `preInstall`, `postInstall`, `doInstallCheck` and `installCheckPhase` inside `derivationArgs` to specify commands to run before/after text file generation and to test the generated file.
+  - Deprecate `checkPhase` argument in favour of `derivationArgs.installCheckPhase`, as the latter emphasize the execution order (`echo ... > "$out"` -> `postInstall` -> `installCheckPhase`).
+  - Redirect `checkPhase` to `installCheckPhase` when only the former is specefied for backward compatibility, with an evaluation-time warning about the rename.
+
+  Apply these changes to the derived build helper `writeShellApplication`.
+  - Redirect `preCheck`/`postCheck` attributes specification to `preInstallCheck`/`postInstallCheck` when only the former is specified for backward compatibility, with an evaluation-time warning about the rename.
+
 - The option `services.postgresql.ensureUsers._.ensurePermissions` has been removed as it's
   not declarative and is broken with newer postgresql versions. Consider using
   [](#opt-services.postgresql.ensureUsers._.ensureDBOwnership)
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 1625b0c96719..d4f03817d1ab 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -89,27 +89,40 @@ rec {
     , text
     , executable ? false
     , destination ? ""
-    , checkPhase ? ""
     , meta ? { }
     , allowSubstitutes ? false
     , preferLocalBuild ? true
     , derivationArgs ? { }
-    }:
+      # Deprecated arguments
+    , checkPhase ? "" # Use derivationArgs.installCheckPhase instead.
+    }@args:
     let
       matches = builtins.match "/bin/([^/]+)" destination;
     in
     runCommand name
       ({
-        inherit text executable checkPhase allowSubstitutes preferLocalBuild;
+        inherit text executable allowSubstitutes preferLocalBuild;
         passAsFile = [ "text" ]
           ++ derivationArgs.passAsFile or [ ];
         meta = lib.optionalAttrs (executable && matches != null)
           {
             mainProgram = lib.head matches;
           } // meta // derivationArgs.meta or {};
+          doInstallCheck = true;
+          installCheckPhase = lib.optionalString (checkPhase != "") (
+            # TODO: Convert to throw after 24.11 branch-off.
+            lib.warn
+              "writeTextFile: checkPhase is deprecated in favour of installCheckPhase, at ${
+                (pos: "${pos.file}:${toString pos.line}") (builtins.unsafeGetAttrPos "checkPhase" args)
+              }"
+              checkPhase
+          );
       } // removeAttrs derivationArgs [ "passAsFile" "meta" ])
       ''
         target=$out${lib.escapeShellArg destination}
+
+        runHook preInstall
+
         mkdir -p "$(dirname "$target")"
 
         if [ -e "$textPath" ]; then
@@ -122,7 +135,11 @@ rec {
           chmod +x "$target"
         fi
 
-        eval "$checkPhase"
+        runHook postInstall
+
+        if [[ -n "$doInstallCheck" ]]; then
+          eval "$installCheckPhase"
+        fi
       '';
 
   # See doc/build-helpers/trivial-build-helpers.chapter.md
@@ -159,7 +176,7 @@ rec {
         #!${runtimeShell}
         ${text}
       '';
-      checkPhase = ''
+      derivationArgs.installCheckPhase = ''
         ${stdenv.shellDryRun} "$target"
       '';
     };
@@ -175,7 +192,7 @@ rec {
         #!${runtimeShell}
         ${text}
       '';
-      checkPhase = ''
+      derivationArgs.installCheckPhase = ''
         ${stdenv.shellDryRun} "$target"
       '';
       meta.mainProgram = name;
@@ -216,15 +233,6 @@ rec {
          Type: AttrSet
        */
       meta ? { },
-      /*
-         The `checkPhase` to run. Defaults to `shellcheck` on supported
-         platforms and `bash -n`.
-
-         The script path will be given as `$target` in the `checkPhase`.
-
-         Type: String
-       */
-      checkPhase ? null,
       /*
          Checks to exclude when running `shellcheck`, e.g. `[ "SC2016" ]`.
 
@@ -257,9 +265,12 @@ rec {
          Type: AttrSet
        */
       derivationArgs ? { },
-    }:
-    writeTextFile {
-      inherit name meta derivationArgs;
+      /* Deprecated, use installCheckPhase instead
+      */
+      checkPhase ? null
+    }@args:
+    (writeTextFile {
+      inherit name meta;
       executable = true;
       destination = "/bin/${name}";
       allowSubstitutes = true;
@@ -283,26 +294,53 @@ rec {
         ${text}
       '';
 
-      checkPhase =
-        # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
-        # but we still want to use writeShellApplication on those platforms
-        let
-          shellcheckSupported = lib.meta.availableOn stdenv.buildPlatform shellcheck-minimal.compiler;
-          excludeFlags = lib.optionals (excludeShellChecks != [ ]) [ "--exclude" (lib.concatStringsSep "," excludeShellChecks) ];
-          shellcheckCommand = lib.optionalString shellcheckSupported ''
-            # use shellcheck which does not include docs
-            # pandoc takes long to build and documentation isn't needed for just running the cli
-            ${lib.getExe shellcheck-minimal} ${lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)} "$target"
-          '';
-        in
-        if checkPhase == null then ''
-          runHook preCheck
-          ${stdenv.shellDryRun} "$target"
-          ${shellcheckCommand}
-          runHook postCheck
-        ''
-        else checkPhase;
-    };
+      derivationArgs = {
+        installCheckPhase =
+          if checkPhase != null then
+            # TODO: Convert to throw after 24.11 branch-off.
+            lib.warn
+              "writeShellApplication: checkPhase is deprecated in favour of installCheckPhase, at ${builtins.unsafeGetAttrPos "checkPhase" args
+                (pos: "${pos.file}:${toString pos.line}") (builtins.unsafeGetAttrPos "checkPhase" args)
+              }"
+              checkPhase
+          else
+            # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
+            # but we still want to use writeShellApplication on those platforms
+            let
+              shellcheckSupported = lib.meta.availableOn stdenv.buildPlatform shellcheck-minimal.compiler;
+              excludeFlags = lib.optionals (excludeShellChecks != [ ]) [ "--exclude" (lib.concatStringsSep "," excludeShellChecks) ];
+              shellcheckCommand = lib.optionalString shellcheckSupported ''
+                # use shellcheck which does not include docs
+                # pandoc takes long to build and documentation isn't needed for just running the cli
+                ${lib.getExe shellcheck-minimal} ${lib.escapeShellArgs (excludeFlags ++ extraShellCheckFlags)} "$target"
+              '';
+            in
+            ''
+              runHook preInstallCheck
+              ${stdenv.shellDryRun} "$target"
+              ${shellcheckCommand}
+              runHook postInstallCheck
+            '';
+      } // derivationArgs;
+    }).overrideAttrs (finalAttrs: previousAttrs: {
+      preCheck = "";
+      postCheck = "";
+      # Redirect preCheck/postCheck specification preInstallCheck/postInstallCheck
+      # and issue a warning.
+      # TODO: Convert to throw after 24.11 branch-off.
+      preInstallCheck = lib.optionalString (finalAttrs.preCheck != "")
+        (lib.warn
+          "writeShellApplication: Expect preInstallCheck instead of preCheck, at ${
+            (pos: "${pos.file}:${toString pos.line}") (builtins.unsafeGetAttrPos "preCheck" finalAttrs)
+          }"
+          finalAttrs.preCheck);
+      postInstallCheck = lib.optionalString (finalAttrs.postCheck != "")
+        (lib.warn
+          "writeShellApplication: Expect postInstallCheck instead of postCheck, at ${
+            (pos: "${pos.file}:${toString pos.line}") (builtins.unsafeGetAttrPos "postCheck" finalAttrs)
+          }"
+          finalAttrs.postCheck);
+    });
 
   # Create a C binary
   # TODO: add to writers? pkgs/build-support/writers
diff --git a/pkgs/build-support/trivial-builders/test/write-shell-script.nix b/pkgs/build-support/trivial-builders/test/write-shell-script.nix
index a5c9f1fae42f..bcd51be87096 100644
--- a/pkgs/build-support/trivial-builders/test/write-shell-script.nix
+++ b/pkgs/build-support/trivial-builders/test/write-shell-script.nix
@@ -3,7 +3,7 @@
 in (writeShellScript "test-script" ''
   echo ${lib.escapeShellArg output}
 '').overrideAttrs (old: {
-  checkPhase = old.checkPhase or "" + ''
+  installCheckPhase = old.installCheckPhase or "" + ''
     expected=${lib.escapeShellArg output}
     got=$("$target")
     if [[ "$got" != "$expected" ]]; then
diff --git a/pkgs/build-support/trivial-builders/test/write-text-file.nix b/pkgs/build-support/trivial-builders/test/write-text-file.nix
index 2e6685c1980b..5c9d35b3c946 100644
--- a/pkgs/build-support/trivial-builders/test/write-text-file.nix
+++ b/pkgs/build-support/trivial-builders/test/write-text-file.nix
@@ -41,7 +41,10 @@ lib.recurseIntoAttrs {
     name = "weird-names";
     destination = "/etc/${veryWeirdName}";
     text = ''passed!'';
-    checkPhase = ''
+    derivationArgs.postInstall = ''
+      echo -n '!!' >> "$target"
+    '';
+    derivationArgs.installCheckPhase = ''
       # intentionally hardcode everything here, to make sure
       # Nix does not mess with file paths
 
@@ -56,7 +59,7 @@ lib.recurseIntoAttrs {
       fi
 
       content=$(<"$fullPath")
-      expected="passed!"
+      expected="passed!!!"
 
       if [ "$content" = "$expected" ]; then
         echo "[PASS] Contents match!"
diff --git a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
index c50f5a4d283f..9fe90b6fd823 100644
--- a/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
+++ b/pkgs/build-support/trivial-builders/test/writeShellApplication.nix
@@ -78,11 +78,26 @@ linkFarm "writeShellApplication-tests" {
       '';
     };
 
-  test-check-phase =
+  test-post-install =
     checkShellApplication {
-      name = "test-check-phase";
+      name = "test-post-install";
+      text = ''
+        hello
+      '';
+      derivationArgs.postInstall = ''
+        echo "world" >> "$target"
+      '';
+      expected = ''
+        hello
+        world
+      '';
+    };
+
+  test-install-check-phase =
+    checkShellApplication {
+      name = "test-install-check-phase";
       text = "";
-      checkPhase = ''
+      derivationArgs.installCheckPhase = ''
         echo "echo -n hello" > $target
       '';
       expected = "hello";
@@ -93,7 +108,7 @@ linkFarm "writeShellApplication-tests" {
       name = "test-argument-forwarding";
       text = "";
       derivationArgs.MY_BUILD_TIME_VARIABLE = "puppy";
-      derivationArgs.postCheck = ''
+      derivationArgs.postInstallCheck = ''
         if [[ "$MY_BUILD_TIME_VARIABLE" != puppy ]]; then
           echo "\$MY_BUILD_TIME_VARIABLE is not set to 'puppy'!"
           exit 1
