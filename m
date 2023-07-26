From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim.rubyEnv: fix cross
Date: Wed, 26 Jul 2023 03:58:08 +0000
Message-ID: <245477.patch.395e173afb5b@nixpkgs.nixlore.dev>
In-Reply-To: <245477@nixpkgs.nixlore.dev>
References: <245477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245477/commits/395e173afb5bf859a2b5b680acac07e672dbf9b4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsCross.aarch64-multiplatform.neovim.rubyEnv
---
 pkgs/applications/editors/neovim/wrapper.nix               | 2 +-
 pkgs/development/ruby-modules/bundled-common/default.nix   | 2 +-
 pkgs/development/ruby-modules/bundled-common/functions.nix | 4 ++--
 pkgs/development/ruby-modules/bundler-env/default.nix      | 4 ++--
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 2352cdb82a44..0ab43a447ce0 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -147,7 +147,7 @@ let
 
     nativeBuildInputs = [ makeWrapper ];
     passthru = {
-      inherit providerLuaRc packpathDirs;
+      inherit providerLuaRc packpathDirs rubyEnv;
       unwrapped = neovim;
       initRc = neovimRcContent;
 
diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 86c885b52dcb..0defc527b24e 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, runCommand, ruby, lib, rsync
+{ stdenv, buildPackages, runCommand, ruby, lib, rsync
 , defaultGemConfig, buildRubyGem, buildEnv
 , makeBinaryWrapper
 , bundler
diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index 746eb2bb112a..f1f8ca761b9c 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -59,8 +59,8 @@ in rec {
     then attrs // gemConfig.${attrs.gemName} attrs
     else attrs);
 
-  genStubsScript = { lib, ruby, confFiles, bundler, groups, binPaths, ... }: ''
-      ${ruby}/bin/ruby ${./gen-bin-stubs.rb} \
+  genStubsScript = { lib, stdenv, buildPackages, ruby, confFiles, bundler, groups, binPaths, ... }: ''
+      ${stdenv.hostPlatform.emulator buildPackages} ${ruby}/bin/ruby ${./gen-bin-stubs.rb} \
         "${ruby}/bin/ruby" \
         "${confFiles}/Gemfile" \
         "$out/${ruby.gemPath}" \
diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index faef3be4d911..7e4fc6579720 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -1,4 +1,4 @@
-{ ruby, lib, callPackage, defaultGemConfig, buildEnv, runCommand
+{ stdenv, buildPackages, ruby, lib, callPackage, defaultGemConfig, buildEnv, runCommand
 , bundler, rsync
 }@defs:
 
@@ -51,7 +51,7 @@ in
         pathsToLink = [ "/lib" ];
 
         postBuild = genStubsScript {
-          inherit lib ruby bundler groups;
+          inherit stdenv buildPackages lib ruby bundler groups;
           confFiles = basicEnv.confFiles;
           binPaths = [ basicEnv.gems.${pname} ];
         } + lib.optionalString (postBuild != null) postBuild;
