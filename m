From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-nvim hardcode nodejs path
Date: Wed, 01 Jul 2020 21:00:07 +0000
Message-ID: <91447.rc448613586@nixpkgs.nixlore.dev>
In-Reply-To: <91447.rc446022755@nixpkgs.nixlore.dev>
References: <91447@nixpkgs.nixlore.dev> <91447.rc446022755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91447#discussion_r448613586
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

> Don't we rather want to override the default nodejs location, and still allow overriding it with `$COC_NODE_PATH`?

@regnat I'm happy to defer to you here.  I wasn't sure what the idiomatic way to do this was, my thinking was that if someone configured a path in nix they wouldn't then want to override it.
