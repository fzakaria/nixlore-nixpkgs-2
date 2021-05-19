From: "Colin Summers" <me@colinxsummers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] initial commit
Date: Wed, 19 May 2021 01:55:31 +0000
Message-ID: <123608.patch.d4846a60edd8@nixpkgs.nixlore.dev>
In-Reply-To: <123608@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608/commits/d4846a60edd816d1f37b79a94a39dc71ae2bacd2
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 109 ++++++++++++++++++++++--
 1 file changed, 103 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 142a04f9a10c..4fac048384f7 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -1,5 +1,31 @@
-{ lib, stdenv, stdenvNoCC, lndir, runtimeShell }:
+{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, zsh, dash, bash}:
 
+let
+  runtime = { 
+    preamble = "#!${runtimeShell}";
+    checkPhase = ''
+      ${stdenv.shell} -n $out
+    '';
+  };
+  bash = { 
+    preamble = "#!${lib.getBin bash}/bin/bash"; 
+    checkPhase = ''
+      ${lib.getBin bash}/bin/bash -n $out
+    '';
+  };
+  zsh = { 
+    preamble = "#!${lib.getBin zsh}/bin/zsh"; 
+    checkPhase = ''
+      ${lib.getBin zsh}/bin/zsh -n $out
+    '';
+  };
+  dash = { 
+    preamble = "#!${lib.getBin dash}/bin/dash"; 
+    checkPhase = ''
+      ${lib.getBin dash}/bin/dash -n $out
+    '';
+  };
+in
 rec {
 
   /* Run the shell command `buildCommand' to produce a store path named
@@ -120,7 +146,7 @@ rec {
         passAsFile = [ "text" ];
         # Pointless to do this on a remote machine.
         preferLocalBuild = true;
-        allowSubstitutes = false;
+        allowSubstituNixOStes = false;
       }
       ''
         n=$out${destination}
@@ -212,17 +238,88 @@ rec {
    *   '';
    *
   */
+  writeShellText = name: text:
+    writeTextFile {
+      inherit name;
+      inherit (runtime) checkPhase;
+      text = ''
+        ${runtime.preamble}
+        ${text}
+        '';
+    };
+  
   writeShellScript = name: text:
     writeTextFile {
       inherit name;
       executable = true;
+      inherit (runtime) checkPhase;
       text = ''
-        #!${runtimeShell}
+        ${runtime.preamble}
+        ${text}
+        '';
+    };
+  
+  writeBashText = name: text:
+    writeTextFile {
+      inherit name;
+      inherit (bash) checkPhase;
+      text = ''
+        ${bash.preamble}
+        ${text}
+        '';
+    };
+  
+  writeBashScript = name: text:
+    writeTextFile {
+      inherit name;
+      executable = true;
+      inherit (bash) checkPhase;
+      text = ''
+        ${bash.preamble}
+        ${text}
+        '';
+    };
+  
+  writeZSHText = name: text:
+    writeTextFile {
+      inherit name;
+      inherit (zsh) checkPhase;
+      text = ''
+        ${zsh.preamble}
+        ${text}
+        '';
+    };
+  
+  writeZSHScript = name: text:
+    writeTextFile {
+      inherit name;
+      executable = true;
+      inherit (zsh) checkPhase;
+      text = ''
+        ${zsh.preamble}
+        ${text}
+        '';
+    };
+  
+  writeDashText = name: text:
+    writeTextFile {
+      inherit name;
+      inherit (dash) checkPhase;
+      text = ''
+        ${dash.preamble}
+        ${text}
+        '';
+    };
+  
+  writeDashScript = name: text:
+    writeTextFile {
+      inherit name;
+      executable = true;
+      inherit (dash) checkPhase;
+      text = ''
+        ${dash.preamble}
         ${text}
         '';
-      checkPhase = ''
-        ${stdenv.shell} -n $out
-      '';
     };
 
   /*
