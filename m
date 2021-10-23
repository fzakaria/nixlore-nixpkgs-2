From: "piotrKantor" <piotrKantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Sat, 23 Oct 2021 14:17:50 +0000
Message-ID: <141982.c950159587@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-950159587
X-GitHub-Login: piotrKantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After disabling Steam, upgrade to unstable worked.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre324423.34ad3ffe08a"`
 - channels(karton): `"nixos-21.05.1412.cf59fbd5396"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
 ```
 (ins)❯ cat $(readlink -f $(which nvim))
#! /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash -e
export NVIM_SYSTEM_RPLUGIN_MANIFEST='/nix/store/0v4gsllwizmh7ky2wgxh8x5qh7h4p18a-neovim-0.5.1/rplugin.vim'
export GEM_HOME='/nix/store/99s8vcnnidaqbpa4bw3390x77cw8rc0y-neovim-ruby-env/lib/ruby/gems/2.7.0'
export PATH=$PATH${PATH:+':'}'/nix/store/99s8vcnnidaqbpa4bw3390x77cw8rc0y-neovim-ruby-env/bin'
export LUA_PATH='/nix/store/1i5cbaldggvvzah68lvm41v31lqangf0-luajit-2.1.0-2021-08-12-env/share/lua/5.1/?.lua;/nix/store/1i5cbaldggvvzah68lvm41v31lqangf0-luajit-2.1.0-2021-08-12-env/share/lua/5.1/?/init.lua'${LUA_PATH:+';'}$LUA_PATH
export LUA_CPATH='/nix/store/1i5cbaldggvvzah68lvm41v31lqangf0-luajit-2.1.0-2021-08-12-env/lib/lua/5.1/?.so'${LUA_CPATH:+';'}$LUA_CPATH
exec -a "$0" "/nix/store/jr7vqxpbhl3j2v0p0lyzq2my6mc9s6al-neovim-unwrapped-0.5.1/bin/nvim"  '--cmd' 'let g:loaded_node_provider=0' '--cmd' 'let g:loaded_python_provider=0' '--cmd' 'let g:python3_host_prog='\''/nix/store/0v4gsllwizmh7ky2wgxh8x5qh7h4p18a-neovim-0.5.1/bin/nvim-python3'\''' '--cmd' 'let g:ruby_host_prog='\''/nix/store/0v4gsllwizmh7ky2wgxh8x5qh7h4p18a-neovim-0.5.1/bin/nvim-ruby'\''' "$@"
```
Neovim is indeed in version 0.5.1, but given configuration still not working.

Also now, every command in terminal works painfully slow.
I'll try to override neovim package in 21.05, but it seems that version is not the issue here.
