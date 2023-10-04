From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPluginsUpdater: nvim-treesitter/update.py should not be run itself as a script
Date: Wed, 04 Oct 2023 14:21:43 +0000
Message-ID: <259005.patch.fb97510eba8b@nixpkgs.nixlore.dev>
In-Reply-To: <259005@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005/commits/fb97510eba8b4f3e999b50da3e258aef17670e39
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/nvim-treesitter/update-shell.nix    | 17 -----------------
 .../vim/plugins/nvim-treesitter/update.py       |  9 ---------
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
deleted file mode 100644
index 04d83d42c873..000000000000
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ pkgs ? import ../../../../../.. { } }:
-
-with pkgs;
-
-let
-  inherit (vimPlugins) nvim-treesitter;
-
-  neovim = pkgs.neovim.override {
-    configure.packages.all.start = [ nvim-treesitter ];
-  };
-in
-
-mkShell {
-  packages = [ neovim nurl python3 ];
-
-  NVIM_TREESITTER = nvim-treesitter;
-}
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
index 027601aeadde..807d8cda0810 100755
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
@@ -1,10 +1,6 @@
-#!/usr/bin/env nix-shell
-#!nix-shell update-shell.nix -i python
-
 import json
 import subprocess
 from concurrent.futures import ThreadPoolExecutor
-from os import environ
 from os.path import dirname, join
 
 configs = json.loads(
@@ -74,8 +70,3 @@ def update_grammars(lockfile: str, treesitter_source_path: str):
         generated_file += "}\n"
 
     open(join(dirname(treesitter_source_path), "generated.nix"), "w").write(generated_file)
-
-
-if __name__ == "__main__":
-    # TODO add lockfile
-    update_grammars()
