From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-dotnet: add test for projectReferences
Date: Fri, 23 Jun 2023 11:57:24 +0000
Message-ID: <239352.patch.3735c76ec34f@nixpkgs.nixlore.dev>
In-Reply-To: <239352@nixpkgs.nixlore.dev>
References: <239352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239352/commits/3735c76ec34ff6a82b31e6fe78a00021037527da
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though it's follwing the documentation, the 'console' test
currently fails because buildDotnetModule isn't handling
projectReferences properly.
---
 .../compilers/dotnet/build-dotnet.nix         | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 036d72a65358..7a0609a147d5 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -24,6 +24,8 @@ assert if type == "sdk" then packages != null else true;
 , runCommand
 , writeShellScript
 , mkNugetDeps
+, buildDotnetModule
+, emptyDirectory
 }:
 
 let
@@ -139,6 +141,8 @@ stdenv.mkDerivation (finalAttrs: rec {
       '' else null;
 
     tests = {
+    } // lib.optionalAttrs (type == "sdk") rec {
+      # `dotnet --version` doesn't work on runtime
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
       };
@@ -153,6 +157,35 @@ stdenv.mkDerivation (finalAttrs: rec {
         # yes, older SDKs omit the comma
         [[ "$output" =~ Hello,?\ World! ]] && touch "$out"
       '';
+
+      classlib = buildDotnetModule rec {
+        name = "classlib-test";
+        dotnet-sdk = finalAttrs.finalPackage;
+        dotnet-runtime = finalAttrs.finalPackage;
+        nugetDeps = emptyDirectory;
+        unpackPhase = ''
+          dotnet new classlib -n ${name}
+        '';
+        sourceRoot = name;
+        packNupkg = true;
+      };
+
+      console = buildDotnetModule rec {
+        name = "console-test";
+        dotnet-sdk = finalAttrs.finalPackage;
+        dotnet-runtime = finalAttrs.finalPackage;
+        nugetDeps = emptyDirectory;
+        unpackPhase = ''
+          dotnet new console -n ${name}
+        '';
+        sourceRoot = name;
+        preConfigure = ''
+          dotnet add package ${classlib.name} --no-restore
+        '';
+        projectReferences = [
+          classlib
+        ];
+      };
     };
   };
 
