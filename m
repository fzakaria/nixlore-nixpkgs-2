From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.{grammarToPlugin,grammarPlugins}: init
Date: Tue, 27 Dec 2022 14:12:47 +0000
Message-ID: <207908.c1365931122@nixpkgs.nixlore.dev>
In-Reply-To: <207908@nixpkgs.nixlore.dev>
References: <207908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207908#issuecomment-1365931122
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awesome ! This is something I've wanted for a long time !

My scenario is: I want to add vimPlugins.orgmode to neovim and have it work out of the box without extra configuration. This is a good example because orgmode needs a treesitter grammar. So I added in vim/overrides.nix
``` 
 orgmode = super.orgmode.overrideAttrs (old: {
    dependencies = with self; [ nvim-treesitter.grammarPlugins.org ];
  });
```
and tested it after a rebuild:
```                                                                                                          
Error detected while processing /home/teto/home/config/nvim/init.lua:
E5113: Error while calling lua chunk: ...pack/myNeovimPackages/start/orgmode/lua/orgmode/init.lua:71: modul
e 'nvim-treesitter.parsers' not found:
        no field package.preload['nvim-treesitter.parsers']
        no file '/nix/store/87z6via3qbw1227398sf24w7xik94rsv-luajit-2.1.0-2022-10-04-env/share/lua/5.1/nvim
-treesitter/parsers.lua'
```
my understanding is that nvim-treesitter.grammarPlugins.org just brings the parser but that was already available via tree-sitter-grammars.tree-sitter-org-nvim. 
Just installing the parser isn't enough, it should bring nvim-treesitter as a dependency. This may create a collision problem but I think we can work around it when files are the same (maybe symlinkEnv doesn't even complain then).
