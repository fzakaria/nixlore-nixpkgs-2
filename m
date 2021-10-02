From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Sat, 02 Oct 2021 23:09:43 +0000
Message-ID: <139827.rc720740096@nixpkgs.nixlore.dev>
In-Reply-To: <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev> <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#discussion_r720740096
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
> @@ -0,0 +1,46 @@
> [...]
> ++++ b/autoload/mkdp/nvim/rpc.vim
> +@@ -53,8 +53,8 @@ function! mkdp#nvim#rpc#get_command() abort
> +   let l:pre_build = s:root_dir . '/app/bin/markdown-preview-' . mkdp#util#get_platform()
> +   if executable(l:pre_build)
> +     let l:cmd = [l:pre_build, '--path', s:script]
> +-  elseif executable('node')
> +-    let l:cmd = ['node', s:root_dir . '/app/index.js', '--path', s:script]
> ++  elseif executable('@node@')

```suggestion
+  else
```
