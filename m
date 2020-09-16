From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] agda: Add shellFor
Date: Wed, 16 Sep 2020 09:53:13 +0000
Message-ID: <98087.patch.d8bbffef9624@nixpkgs.nixlore.dev>
In-Reply-To: <98087@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087/commits/d8bbffef96247438c4df6411fb11b748e9fa5f6d
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/agda.section.md | 11 +++++++++--
 pkgs/build-support/agda/default.nix      | 14 ++++++++++++--
 pkgs/top-level/agda-packages.nix         |  4 ++--
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 70f7357ade1b..efe9b8ea592c 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -160,10 +160,17 @@ By default, Agda sources are files ending on `.agda`, or literate Agda files end
 
 ## Creating a development environment {#creating-a-development-environment}
 
-You can create a `nix-shell` containing `agda` with all dependency libraries by accessing the `env` attribute of an Agda derivation.
-Assuming that you have already created an Agda package `mypkg` using `agdaPackages.mkDerivation`,
+You can create a `nix-shell` containing `agda` with all dependency libraries with the function `agdaPackages.shellFor`.
+Assuming that you have already created an agda package `mypkg` using `agdaPackages.mkDerivation`,
 create a file `shell.nix` containing:
 
+```nix
+{ nixpkgs ? import <nixpkgs> {} }:
+(nixpkgs.pkgs.agdaPackages.shellFor (import ./mypkg.nix))
+```
+
+For convenience, you can also arrive at the same result by accessing the `env` attribute of an Agda derivation:
+
 ```nix
 (import ./mypkg.nix).env
 ```
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index a0784a736c51..c053a44853cc 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -46,6 +46,11 @@ let
 
   filterAgdaBuildInputs = builtins.filter (p: p ? isAgdaDerivation);
 
+  shellFor = agdaDrv: mkShell {
+    buildInputs = [ (withPackages (filterAgdaBuildInputs agdaDrv.buildInputs)) ];
+    inputsFrom = agdaDrv.buildInputs ++ agdaDrv.nativeBuildInputs;
+  };
+
   defaults =
     { pname
     , meta
@@ -81,11 +86,16 @@ let
         '';
         meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
 
-        env = withPackages buildInputs;
+        env = stdenv.mkDerivation {
+          name = "agda-shell-for-${pname}";
+          buildInputs = [ (withPackages buildInputs) ];
+          phases = ["installPhase"];
+          installPhase = "echo $buildInputs > $out";
+        };
       };
 in
 {
   mkDerivation = args: stdenv.mkDerivation (args // defaults args);
 
-  inherit withPackages withPackages';
+  inherit withPackages withPackages' shellFor;
 }
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 7434134d28f2..d6814bce491b 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -7,9 +7,9 @@ let
     inherit (callPackage ../build-support/agda {
       inherit Agda self;
       inherit (pkgs.haskellPackages) ghcWithPackages;
-    }) withPackages mkDerivation;
+    }) withPackages mkDerivation shellFor;
   in {
-    inherit mkDerivation;
+    inherit mkDerivation shellFor;
 
     lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
 
