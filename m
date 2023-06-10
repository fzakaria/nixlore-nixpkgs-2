From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neovimUtils.grammarToPlugin:_install_tree-sitte?= =?utf-8?q?r_grammars_for_neovim_=E2=80=A6?=
Date: Sat, 10 Jun 2023 16:32:48 +0000
Message-ID: <234993.c1585729148@nixpkgs.nixlore.dev>
In-Reply-To: <234993@nixpkgs.nixlore.dev>
References: <234993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234993#issuecomment-1585729148
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because IIRC putting parsers under the parser directory is a nvim-treesitter convention, but not a neovim one

It is a neovim one. Goal is to be able to use neovim without lspconfig or nvim-treesitter afterall.
:h parser says 
```
Parsers are searched for as `parser/{lang}.*` in any 'runtimepath' directory.
```
.. which is why I think it should live outside nvim-treesitter nix files to make it clear.

> Isn't that what nvim-treesitter.grammarPlugins does?

Seems like it. These are tied to nvim-treesitter's lockfile though. I was thinking of providing grammars generated from pkgs/development/tools/parsing/tree-sitter/ too.  
For instance
```
ls $(nix-build -A vimPlugins.nvim-treesitter.grammarPlugins.http)          
parser
```
while  https://github.com/rest-nvim/tree-sitter-http contains its queries too `ls $( nix-build -A tree-sitter-grammars.tree-sitter-http)` list queries (but parser is not in the correct folder)
