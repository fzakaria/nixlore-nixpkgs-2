From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Sun, 10 Oct 2021 20:14:30 +0000
Message-ID: <140118.c939545789@nixpkgs.nixlore.dev>
In-Reply-To: <140118@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#issuecomment-939545789
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't seen this PR while trying to figure out why no plugins were loading, here's an alternative implementation that keeps the `split` method, in case anyone has a similar issue and wants an alternative solution
```diff
From c16917bc6d5577bf51a5ed1e90a62e47e561f56d Mon Sep 17 00:00:00 2001
From: Samuel Dionne-Riel <samuel@dionne-riel.com>
Date: Sun, 10 Oct 2021 16:05:59 -0400
Subject: [PATCH] vimPlugins: fix Plug losing string context

This would, in turn, mean store path references wouldn't stick when
copying closures.

This was observed in a setup where a build machine is used with
`--build-host` to build the system configuration.

Reverting d9d1a11aed1761bc3a9d95dd2b8d154c44d4feec brought back the
references.
---
 pkgs/misc/vim-plugins/vim-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index 60b9b60806d..0672455ddcc 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -293,7 +293,7 @@ let
       /* vim-plug is an extremely popular vim plugin manager.
       */
       /* Remove repeated "/." suffixes from a path */
-      stripDots = path: lib.head (builtins.split "(/\\.)*$" path);
+      stripDots = path: lib.addContextFrom path (lib.head (builtins.split "(/\\.)*$" path));
       plugImpl =
       (''
         source ${vimPlugins.vim-plug.rtp}/plug.vim
-- 
2.33.0
```
