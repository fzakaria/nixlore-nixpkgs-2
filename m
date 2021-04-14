From: "Matthieu Coudron" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 14 Apr 2021 21:51:27 +0000
Message-ID: <119467.patch.d9ce0277aa9a@nixpkgs.nixlore.dev>
In-Reply-To: <119467@nixpkgs.nixlore.dev>
References: <119467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119467/commits/d9ce0277aa9a49913e75525e9572a97c35e5a38f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vim-plugins/vim-utils.nix |  6 ++----
 pkgs/test/vim/configs.nix           | 10 ----------
 pkgs/test/vim/default.nix           |  2 --
 3 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/test/vim/configs.nix

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 485b7ba7432a..c55e8aa0a011 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -196,7 +196,7 @@ let
       depsOfOptionalPlugins = lib.subtractLists opt (findDependenciesRecursively opt);
       startWithDeps = findDependenciesRecursively start;
     in
-      ["mkdir -p $out/pack/${packageName}/start"]
+      [ "mkdir -p $out/pack/${packageName}/start" ]
       # To avoid confusion, even dependencies of optional plugins are added
       # to `start` (except if they are explicitly listed as optional plugins).
       ++ (builtins.map (link packageName "start") (lib.unique (startWithDeps ++ depsOfOptionalPlugins)))
@@ -207,9 +207,7 @@ let
       stdenv.mkDerivation {
         name = "vim-pack-dir";
         src = ./.;
-        installPhase = lib.concatStringsSep
-                          "\n"
-                          (lib.flatten (lib.mapAttrsToList packageLinks packages));
+        installPhase = lib.concatStringsSep "\n" (lib.flatten (lib.mapAttrsToList packageLinks packages));
         preferLocalBuild = true;
       }
     );
diff --git a/pkgs/test/vim/configs.nix b/pkgs/test/vim/configs.nix
deleted file mode 100644
index 5f42e4297e07..000000000000
--- a/pkgs/test/vim/configs.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-# nix-instantiate --eval --strict . -A tests.vimConfigs
-{ lib, pkgs }:
-
-with lib;
-lib.runTests {
-  testMandatoryCheck = {
-    expr = vimUtils.vimrcContent { customRC = ""; };
-    expected = "toto";
-  };
-}
diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
index 62679e781c9b..4ca004a60c34 100644
--- a/pkgs/test/vim/default.nix
+++ b/pkgs/test/vim/default.nix
@@ -1,5 +1,3 @@
-#
-#
 { vimUtils, vim_configurable, neovim, vimPlugins
 , lib, fetchFromGitHub,
 }:
