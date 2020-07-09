From: "Adrian Hesketh" <a-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Include custom package in vim docs
Date: Thu, 09 Jul 2020 20:37:48 +0000
Message-ID: <92811.patch.e26e1439565b@nixpkgs.nixlore.dev>
In-Reply-To: <92811@nixpkgs.nixlore.dev>
References: <92811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92811/commits/e26e1439565b17c0da32b7a14e72e12f840a6741
X-GitHub-Login: a-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe how to package a plugin that doesn't exist in nixpkgs (and also how to include an external file).
---
 doc/languages-frameworks/vim.section.md | 62 +++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 4911509212e6..a4f7327ca8fd 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -121,6 +121,68 @@ The resulting package can be added to `packageOverrides` in `~/.nixpkgs/config.n
 
 After that you can install your special grafted `myVim` or `myNeovim` packages.
 
+### What if your favourite Vim plugin isn't already packaged?
+
+If one of your favourite plugins isn't packaged, you can package it yourself:
+
+```
+{ config, pkgs, ... }:
+
+let
+
+  coverage = pkgs.vimUtils.buildVimPlugin {
+    name = "vim-coverage";
+    src = pkgs.fetchFromGitHub {
+      owner = "ruanyl";
+      repo = "coverage.vim";
+      rev = "1d4cd01e1e99d567b640004a8122be8105046921";
+      sha256 = "1vr6ylppwd61rj0l7m6xb0scrld91wgqm0bvnxs54b20vjbqcsap";
+    };
+  };
+
+  easygrep = pkgs.vimUtils.buildVimPlugin {
+    name = "vim-easygrep";
+    src = pkgs.fetchFromGitHub {
+      owner = "dkprice";
+      repo = "vim-easygrep";
+      rev = "d0c36a77cc63c22648e792796b1815b44164653a";
+      sha256 = "0y2p5mz0d5fhg6n68lhfhl8p4mlwkb82q337c22djs4w5zyzggbc";
+    };
+  };
+
+in
+
+{
+  environment.variables = { EDITOR = "vim"; };
+
+  environment.systemPackages = [
+    pkgs.fzf
+    pkgs.git
+    pkgs.gitAndTools.gh
+    pkgs.nodejs
+    pkgs.nodePackages.serverless
+    pkgs.ripgrep
+    (
+      pkgs.neovim.override {
+        vimAlias = true;
+        configure = {
+          packages.myPlugins = with pkgs.vimPlugins; {
+          start = [
+            vim-go # already packaged plugin
+            vim-nix
+            coverage # custom package
+            easygrep # custom package
+          ];
+          opt = [];
+        };
+        customRC = builtins.readFile ./../dotfiles/.vimrc;
+      };
+     }
+    )
+  ];
+}
+```
+
 ## Managing plugins with vim-plug
 
 To use [vim-plug](https://github.com/junegunn/vim-plug) to manage your Vim
