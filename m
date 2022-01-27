From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stdenv/generic: take lib as an argument
Date: Thu, 27 Jan 2022 21:08:40 +0000
Message-ID: <157056.patch.154e97d0b59d@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056/commits/154e97d0b59d15953a2c3e6134bd02d7b3700fb4
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unify the lib used in stdenv/generic with the one passed to pkgs/top-level
---
 pkgs/stdenv/darwin/default.nix  | 4 ++--
 pkgs/stdenv/freebsd/default.nix | 6 +++---
 pkgs/stdenv/generic/default.nix | 4 +++-
 pkgs/stdenv/linux/default.nix   | 4 ++--
 pkgs/stdenv/native/default.nix  | 2 +-
 pkgs/stdenv/nix/default.nix     | 2 +-
 6 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9a7cd9aa9dee..4b9bd32a2749 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -146,7 +146,7 @@ rec {
         '' + mkExtraBuildCommands cc;
       });
 
-      thisStdenv = import ../generic {
+      thisStdenv = import ../generic lib {
         name = "${name}-stdenv-darwin";
 
         inherit config shell extraBuildInputs;
@@ -665,7 +665,7 @@ rec {
         inherit binutils binutils-unwrapped;
       };
     in
-    import ../generic rec {
+    import ../generic lib rec {
       name = "stdenv-darwin";
 
       inherit config;
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index de6608587605..95b917ee44ae 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -200,7 +200,7 @@ in
       curl = bootstrapTools;
     };
 
-    stdenv = import ../generic {
+    stdenv = import ../generic lib {
       name = "stdenv-freebsd-boot-1";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
@@ -220,7 +220,7 @@ in
 
     inherit (prevStage) bootstrapTools;
 
-    stdenv = import ../generic {
+    stdenv = import ../generic lib {
       name = "stdenv-freebsd-boot-0";
       inherit config;
       initialPath = [ prevStage.bootstrapTools ];
@@ -234,7 +234,7 @@ in
 
   (prevStage: {
     inherit config overlays;
-    stdenv = import ../generic rec {
+    stdenv = import ../generic lib rec {
       name = "stdenv-freebsd-boot-3";
       inherit config;
 
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 4fa9ad6de2ee..619f47dc73c7 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -1,4 +1,6 @@
-let lib = import ../../../lib; stdenv-overridable = lib.makeOverridable (
+lib:
+
+let stdenv-overridable = lib.makeOverridable (
 
 argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index dbaff342fb1a..38194f92ac69 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -86,7 +86,7 @@ let
 
     let
 
-      thisStdenv = import ../generic {
+      thisStdenv = import ../generic lib {
         name = "${name}-stdenv-linux";
         buildPlatform = localSystem;
         hostPlatform = localSystem;
@@ -390,7 +390,7 @@ in
   # binutils built.
   (prevStage: {
     inherit config overlays;
-    stdenv = import ../generic rec {
+    stdenv = import ../generic lib rec {
       name = "stdenv-linux";
 
       buildPlatform = localSystem;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 87862b84bc1b..03f8ce526d9e 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -80,7 +80,7 @@ let
   makeStdenv =
     { cc, fetchurl, extraPath ? [], overrides ? (self: super: { }), extraNativeBuildInputs ? [] }:
 
-    import ../generic {
+    import ../generic lib {
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index e9e9936ccd80..b08f89ab46db 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -10,7 +10,7 @@ bootStages ++ [
   (prevStage: {
     inherit config overlays;
 
-    stdenv = import ../generic rec {
+    stdenv = import ../generic lib rec {
       inherit config;
 
       inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
