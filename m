From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Fri, 01 Oct 2021 05:36:56 +0000
Message-ID: <138349.c931913799@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349#issuecomment-931913799
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 60b9b60806d..c78af017e5b 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -294,12 +294,22 @@ let
       */
       /* Remove repeated "/." suffixes from a path */
       stripDots = path: lib.head (builtins.split "(/\\.)*$" path);
+      plugFormat = path:
+        let
+          stripped = stripDots path;
+        in if stripped == path then
+          "Plug '${path}'"
+        else
+          /* path is here duplicated to ensure we still reference the full
+             path in the nix derivation, once rewriten with stripDots, the
+             edge is removed. */
+          "\"from ${path}\nPlug '${stripped}'";
       plugImpl =
       (''
         source ${vimPlugins.vim-plug.rtp}/plug.vim
         silent! call plug#begin('/dev/null')

-        '' + (lib.concatMapStringsSep "\n" (pkg: "Plug '${stripDots pkg.rtp}'") plug.plugins) + ''
+        '' + (lib.concatMapStringsSep "\n" (pkg: plugFormat pkg.rtp) plug.plugins) + ''

         call plug#end()
       '');
```
