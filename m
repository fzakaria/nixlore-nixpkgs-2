From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] runPythonScript: extract from fwupd into trivial-builders.nix
Date: Sat, 14 Jan 2023 18:58:21 +0000
Message-ID: <210745.patch.d55d3f2f3e33@nixpkgs.nixlore.dev>
In-Reply-To: <210745@nixpkgs.nixlore.dev>
References: <210745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210745/commits/d55d3f2f3e33018fceb02492cb9036d33516cb1b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix       | 24 ++++++++++++++++++-
 .../linux/firmware/fwupd/default.nix          | 11 ++-------
 pkgs/top-level/stage.nix                      |  1 +
 3 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 80c3214f06a3..a4eac859fc82 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, shellcheck, python3 }:
 
 let
   inherit (lib)
@@ -826,4 +826,26 @@ rec {
     outputHash = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
     preferLocalBuild = true;
   } "mkdir $out";
+
+  runPythonScript = name: runPythonScriptWith { inherit name; };
+
+  runPythonScriptWith =
+    {
+      # name of the resulting derivation
+      name,
+      python ? python3,
+    }:
+    pythonScript:
+
+    runCommand name {
+      nativeBuildInputs = [
+        python
+      ];
+      passAsFile = [
+        "pythonScript"
+      ];
+      inherit pythonScript;
+    } ''
+      exec python3 "$pythonScriptPath"
+    '';
 }
diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index 66cfbef940bf..eee625dc6e78 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -45,7 +45,7 @@
 , tpm2-tools
 , fwupd-efi
 , nixosTests
-, runCommand
+, runPythonScript
 , unstableGitUpdater
 , modemmanager
 , libqmi
@@ -76,13 +76,6 @@ let
   # Experimental
   haveFlashrom = false;
 
-  runPythonCommand = name: buildCommandPython: runCommand name {
-    nativeBuildInputs = [ python3 ];
-      inherit buildCommandPython;
-  } ''
-    exec python3 -c "$buildCommandPython"
-  '';
-
   test-firmware =
     let
       version = "unstable-2021-11-02";
@@ -360,7 +353,7 @@ let
       in {
         installedTests = nixosTests.installed-tests.fwupd;
 
-        passthruMatches = runPythonCommand "fwupd-test-passthru-matches" ''
+        passthruMatches = runPythonScript "fwupd-test-passthru-matches" ''
           import itertools
           import configparser
           import os
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e5412c409ed5..071a1a163029 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -104,6 +104,7 @@ let
     import ../build-support/trivial-builders.nix {
       inherit lib;
       inherit (self) runtimeShell stdenv stdenvNoCC;
+      inherit (self) python3;
       inherit (self.pkgsBuildHost) shellcheck;
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
