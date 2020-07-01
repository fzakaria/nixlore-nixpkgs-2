From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-nvim hardcode nodejs path
Date: Wed, 01 Jul 2020 21:17:29 +0000
Message-ID: <91447.rc448620972@nixpkgs.nixlore.dev>
In-Reply-To: <91447.rc446022755@nixpkgs.nixlore.dev>
References: <91447@nixpkgs.nixlore.dev> <91447.rc446022755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91447#discussion_r448620972
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch b/pkgs/misc/vim-plugins/patches/coc-nvim/nodejs-path.patch
> @@ -0,0 +1,39 @@
> [...]
> +--- a/autoload/coc/util.vim
> ++++ b/autoload/coc/util.vim
> +@@ -325,7 +325,7 @@ function! coc#util#job_command()
> +   if (has_key(g:, 'coc_node_path'))
> +     let node = expand(g:coc_node_path)
> +   else
> +-    let node = $COC_NODE_PATH == '' ? 'node' : $COC_NODE_PATH
> ++    let node = '@nodejs@' == '' ? 'node' : '@nodejs@'

> you could export COC_NODE_PATH or ask coc to default to `g:node_host_prog` that is set in neovim wrapper ?

@teto:

1. Setting COC_NODE_PATH would be ideal if executed directly but since it's a vim plugin I'm not sure whether it would be desirable to export `COC_NODE_PATH` to neovim.  Is there a way to do this cleanly?

2. Defaulting to g:node_host_prog may make sense but since that's not nix specific functionality so maybe that should be handled upstream?
