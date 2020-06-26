From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-nvim hardcode nodejs path
Date: Fri, 26 Jun 2020 07:46:13 +0000
Message-ID: <91447.rc446022755@nixpkgs.nixlore.dev>
In-Reply-To: <91447.patch.b90b6c3c1986@nixpkgs.nixlore.dev>
References: <91447@nixpkgs.nixlore.dev> <91447.patch.b90b6c3c1986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91447#discussion_r446022755
X-GitHub-Login: thufschmitt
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

```suggestion
+    let node = '$COC_NODE_PATH' == '' ? '@nodejs@' : $COC_NODE_PATH
```

Don't we rather want to override the default nodejs location, and still allow overriding it with `$COC_NODE_PATH`?
