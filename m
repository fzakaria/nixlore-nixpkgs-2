From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (vimPlugins.vim-plug, potentially others) buildVimPluginFrom2Nix installs files to root
Date: Tue, 05 Apr 2022 11:57:07 +0000
Message-ID: <138644.c1088614119@nixpkgs.nixlore.dev>
In-Reply-To: <138644@nixpkgs.nixlore.dev>
References: <138644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138644#issuecomment-1088614119
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got to try this now, and it isn't solved. I think the issue I had here might be that nothing from `nixpkgs.vimPlugins` is supposed to be installed directly via nix-env?

It seems like the plugins in `vimPlugins` are supposed to be installed with [`vim.customize`](https://github.com/NixOS/nixpkgs/blob/f6f53dfa0b53b36c7e4b556d236886abf3fe49ed/pkgs/applications/editors/vim/plugins/vim-utils.nix#L19)?

But also, when looking at [this implementation of vim-plug](https://github.com/NixOS/nixpkgs/blob/f6f53dfa0b53b36c7e4b556d236886abf3fe49ed/pkgs/applications/editors/vim/plugins/vim-utils.nix#L303), I notice that it mentions `vimPlugins.plug.rtp`, which I've never seen before, I would expect that to be `.out`. And additionally, I saw that it seems to be possible to use `vim.override { plug.plugins = with vimPlugins; [ <plugins> ] }` to install plugins? Not sure what the intended way of doing this is, but it certainly seems like directly installing anything from `vimPlugins` is not intended.
