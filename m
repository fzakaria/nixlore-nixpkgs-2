From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Sat, 02 Oct 2021 23:09:03 +0000
Message-ID: <139827.rc720740040@nixpkgs.nixlore.dev>
In-Reply-To: <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev> <139827.patch.98ca06bd04c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#discussion_r720740040
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch b/pkgs/misc/vim-plugins/markdown-preview-nvim/fix-node-paths.patch
> @@ -0,0 +1,46 @@
> [...]
> ++++ b/autoload/health/mkdp.vim
> +@@ -9,8 +9,8 @@ function! health#mkdp#check() abort
> +     call health#report_info('Pre build: ' . l:mkdp_server_script)
> +     call health#report_info('Pre build version: ' . mkdp#util#pre_build_version())
> +     call health#report_ok('Using pre build')
> +-  elseif executable('node')
> +-    call health#report_info('Node version: ' . system('node --version'))
> ++  elseif executable('@node@')

pretty sure `@node@` would always be executable
```suggestion
+  else
```
