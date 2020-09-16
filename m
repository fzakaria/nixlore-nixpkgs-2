From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] agda: Add env to agda packages
Date: Wed, 16 Sep 2020 09:53:12 +0000
Message-ID: <98087.patch.dad8e5796da8@nixpkgs.nixlore.dev>
In-Reply-To: <98087@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087/commits/dad8e5796da8219315bc951dd0acdbb8d2d371bf
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/agda.section.md | 13 +++++++++++++
 pkgs/build-support/agda/default.nix      |  6 +++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index 2b7c35f68d3b..70f7357ade1b 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -158,6 +158,19 @@ This can be overridden.
 
 By default, Agda sources are files ending on `.agda`, or literate Agda files ending on `.lagda`, `.lagda.tex`, `.lagda.org`, `.lagda.md`, `.lagda.rst`. The list of recognised Agda source extensions can be extended by setting the `extraExtensions` config variable.
 
+## Creating a development environment {#creating-a-development-environment}
+
+You can create a `nix-shell` containing `agda` with all dependency libraries by accessing the `env` attribute of an Agda derivation.
+Assuming that you have already created an Agda package `mypkg` using `agdaPackages.mkDerivation`,
+create a file `shell.nix` containing:
+
+```nix
+(import ./mypkg.nix).env
+```
+
+This will bring `agda` in scope with all dependencies of your package,
+but not build your package itself (which is useful if you are developing it currently).
+
 ## Adding Agda packages to Nixpkgs {#adding-agda-packages-to-nixpkgs}
 
 To add an Agda package to `nixpkgs`, the derivation should be written to `pkgs/development/libraries/agda/${library-name}/` and an entry should be added to `pkgs/top-level/agda-packages.nix`. Here it is called in a scope with access to all other Agda libraries, so the top line of the `default.nix` can look like:
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 44d5ebb9f523..a0784a736c51 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -44,6 +44,8 @@ let
     "lagda.tex"
   ];
 
+  filterAgdaBuildInputs = builtins.filter (p: p ? isAgdaDerivation);
+
   defaults =
     { pname
     , meta
@@ -56,7 +58,7 @@ let
     , extraExtensions ? []
     , ...
     }: let
-      agdaWithArgs = withPackages (builtins.filter (p: p ? isAgdaDerivation) buildInputs);
+      agdaWithArgs = withPackages (filterAgdaBuildInputs buildInputs);
     in
       {
         inherit libraryName libraryFile;
@@ -78,6 +80,8 @@ let
           runHook postInstall
         '';
         meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
+
+        env = withPackages buildInputs;
       };
 in
 {
