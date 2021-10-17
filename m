From: "piotrKantor" <piotrKantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Sun, 17 Oct 2021 17:23:28 +0000
Message-ID: <141982.c945162749@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-945162749
X-GitHub-Login: piotrKantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `$'''` in documentation looks unusual, and cannot build.

I don't have home-manager installed.
results to command you mentioned:
```
❯ cat $(readlink -f $(which nvim))
fish: $(...) is not supported. In fish, please use '(which)'.
cat $(readlink -f $(which nvim))
                  ^

~
❯ bash

~
(ins)❯ cat $(readlink -f $(which nvim))
#! /nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/bash -e
export NVIM_SYSTEM_RPLUGIN_MANIFEST='/nix/store/4r3jg926wd3n4dqp009wkpvkzrf6722i-neovim-0.4.4/rplugin.vim'
export GEM_HOME='/nix/store/i9lb2w56ys5j26acfcrc4y201chlirfg-neovim-ruby-env/lib/ruby/gems/2.7.0'
export PATH=$PATH${PATH:+':'}'/nix/store/i9lb2w56ys5j26acfcrc4y201chlirfg-neovim-ruby-env/bin'
exec -a "$0" "/nix/store/2g6q0fxp9c7w210j5v4gmzf9z6hip0ag-neovim-unwrapped-0.4.4/bin/nvim"  '--cmd' 'let g:loaded_node_provider=0' '--cmd' 'let g:loaded_python_provider=0' '--cmd' 'let g:python3_host_prog='\''/nix/store/4r3jg926wd3n4dqp009wkpvkzrf6722i-neovim-0.4.4/bin/nvim-python3'\''' '--cmd' 'let g:ruby_host_prog='\''/nix/store/4r3jg926wd3n4dqp009wkpvkzrf6722i-neovim-0.4.4/bin/nvim-ruby'\''' "$@"
```

Don't understand that part:
>  see if neovim is wrapped with a -u FILE call and check that FILE contains set nu
