From: "anirudhb" <anirudhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: remove trailing '/.' from vim-plug plugin paths
Date: Sat, 18 Sep 2021 01:26:01 +0000
Message-ID: <138349.patch.547e0c43861c@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349/commits/547e0c43861c06fe66e25b3427fb97a40a2d7bff
X-GitHub-Login: anirudhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason vim-plug doesn't seem to like that. This fixes it so
that it can properly load the plugins.
---
 pkgs/misc/vim-plugins/vim-utils.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 3e609b575119..3bf5dcd9a816 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -292,12 +292,14 @@ let
 
       /* vim-plug is an extremely popular vim plugin manager.
       */
+      /* Remove repeated "/." suffixes from a path */
+      stripDots = path: lib.head (builtins.split "(/\\.)*$" path);
       plugImpl =
       (''
         source ${vimPlugins.vim-plug.rtp}/plug.vim
         silent! call plug#begin('/dev/null')
 
-        '' + (lib.concatMapStringsSep "\n" (pkg: "Plug '${pkg.rtp}'") plug.plugins) + ''
+        '' + (lib.concatMapStringsSep "\n" (pkg: "Plug '${stripDots pkg.rtp}'") plug.plugins) + ''
 
         call plug#end()
       '');
