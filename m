From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Sat, 02 Oct 2021 23:09:56 +0000
Message-ID: <139827.rc720740131@nixpkgs.nixlore.dev>
In-Reply-To: <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev> <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#discussion_r720740131
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
> @@ -0,0 +1,46 @@
> [...]
> +--- a/autoload/mkdp/rpc.vim
> ++++ b/autoload/mkdp/rpc.vim
> +@@ -59,9 +59,9 @@ function! mkdp#rpc#start_server() abort
> +   let l:mkdp_server_script = s:mkdp_root_dir . '/app/bin/markdown-preview-' . mkdp#util#get_platform()
> +   if executable(l:mkdp_server_script)
> +     let l:cmd = [l:mkdp_server_script, '--path', s:mkdp_root_dir . '/app/server.js']
> +-  elseif executable('node')
> ++  elseif executable('@node@')

```suggestion
+  else
```
