From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-sitter: 0.20.2 -> 0.20.4 and updater script fixes
Date: Mon, 24 Jan 2022 15:23:44 +0000
Message-ID: <156488.c1020215877@nixpkgs.nixlore.dev>
In-Reply-To: <156488@nixpkgs.nixlore.dev>
References: <156488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156488#issuecomment-1020215877
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rvolosatovs curious that this seems to fix that for you, as you should still be on the old lua parser. I would have expected #156535 to at least be required.

I only really tested with Rust (highlighter was broken), everything is handled via Nix.

Edit: Added `nvim-treesitter` `checkhealth`
```
nvim-treesitter: require("nvim-treesitter.health").check()
========================================================================
## Installation
  - WARNING: `tree-sitter` executable not found (parser generator, only needed for :TSInstallFromGrammar, not required for :TSInstall)
  - WARNING: `node` executable not found (only needed for :TSInstallFromGrammar, not required for :TSInstall)
  - OK: `git` executable found.
  - OK: `gcc` executable found. Selected from { "gcc", "cc", "gcc", "clang", "cl", "zig" }
    Version: gcc (GCC) 10.3.0
  - OK: Neovim was compiled with tree-sitter runtime ABI version 14 (required >=13). Parsers must be compatible with runtime ABI.

## Parser/Features H L F I J
  - c_sharp        ✓ ✓ ✓ . ✓ 
  - typescript     ✓ ✓ ✓ ✓ ✓ 
  - tsx            ✓ ✓ ✓ ✓ ✓ 
  - javascript     ✓ ✓ ✓ ✓ ✓ 
  - lua            x x x x x 
  - scala          ✓ . ✓ . ✓ 
  - supercollider  ✓ ✓ ✓ ✓ ✓ 
  - haskell        ✓ . . . ✓ 
  - clojure        ✓ ✓ ✓ . ✓ 
  - commonlisp     ✓ ✓ ✓ . . 
  - go             ✓ ✓ ✓ ✓ ✓ 
  - glimmer        ✓ . . . . 
  - cuda           ✓ ✓ ✓ ✓ ✓ 
  - pug            ✓ . . . ✓ 
  - dockerfile     ✓ . . . ✓ 
  - vue            ✓ . ✓ ✓ ✓ 
  - elm            ✓ . . . ✓ 
  - rust           ✓ ✓ ✓ ✓ ✓ 
  - yaml           ✓ ✓ ✓ ✓ ✓ 
  - yang           ✓ . ✓ . . 
  - ledger         ✓ . ✓ ✓ ✓ 
  - r              ✓ ✓ . . . 
  - nix            ✓ ✓ ✓ . ✓ 
  - python         ✓ ✓ ✓ ✓ ✓ 
  - dart           ✓ ✓ . ✓ ✓ 
  - toml           ✓ ✓ ✓ ✓ ✓ 
  - gomod          ✓ . . . ✓ 
  - rst            ✓ ✓ . . ✓ 
  - dot            ✓ . . . ✓ 
  - graphql        ✓ . . ✓ ✓ 
  - ql             ✓ ✓ . ✓ ✓ 
  - ruby           ✓ ✓ ✓ ✓ ✓ 
  - make           ✓ . . . ✓ 
  - verilog        x x x . x 
  - perl           ✓ . . . . 
  - jsdoc          ✓ . . . . 
  - gdscript       ✓ ✓ . . ✓ 
  - bash           ✓ ✓ ✓ . ✓ 
  - beancount      ✓ . ✓ . . 
  - bibtex         ✓ . ✓ ✓ . 
  - fish           ✓ ✓ ✓ ✓ ✓ 
  - comment        ✓ . . . . 
  - zig            ✓ . ✓ ✓ ✓ 
  - php            ✓ ✓ ✓ ✓ ✓ 
  - latex          ✓ . ✓ . ✓ 
  - fortran        ✓ . ✓ ✓ . 
  - sparql         ✓ ✓ ✓ ✓ ✓ 
  - hjson          ✓ ✓ ✓ ✓ ✓ 
  - java           ✓ ✓ . ✓ ✓ 
  - vim            ✓ ✓ . . ✓ 
  - json5          ✓ . . . ✓ 
  - kotlin         x ✓ x . ✓ 
  - pioasm         ✓ . . . ✓ 
  - html           ✓ ✓ ✓ ✓ ✓ 
  - cmake          ✓ . ✓ . . 
  - turtle         ✓ ✓ ✓ ✓ ✓ 
  - c              ✓ ✓ ✓ ✓ ✓ 
  - css            ✓ . ✓ ✓ ✓ 
  - llvm           ✓ . . . . 
  - scss           ✓ . . ✓ . 
  - svelte         ✓ . ✓ ✓ ✓ 
  - http           ✓ . . . ✓ 
  - erlang         . . . . . 
  - query          ✓ ✓ ✓ ✓ ✓ 
  - prisma         ✓ . . . . 
  - elixir         ✓ ✓ ✓ ✓ ✓ 
  - regex          ✓ . . . . 
  - surface        ✓ . ✓ ✓ ✓ 
  - glsl           ✓ ✓ ✓ ✓ ✓ 
  - ocaml_interface✓ ✓ ✓ . ✓ 
  - heex           ✓ ✓ ✓ ✓ ✓ 
  - julia          ✓ ✓ ✓ ✓ ✓ 
  - ocaml          ✓ ✓ ✓ . ✓ 
  - tlaplus        ✓ . ✓ . ✓ 
  - norg           . . . . . 
  - cpp            ✓ ✓ ✓ ✓ ✓ 
  - markdown       x . x . x 
  - fennel         ✓ ✓ . . ✓ 
  - json           ✓ ✓ ✓ ✓ . 

  Legend: H[ighlight], L[ocals], F[olds], I[ndents], In[j]ections
         +) multiple parsers found, only one will be used
         x) errors found in the query, try to run :TSUpdate {lang}

## The following errors have been detected:
  - ERROR: lua(highlights): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 503
  - ERROR: lua(locals): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 15
  - ERROR: lua(folds): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 92
  - ERROR: lua(indents): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 29
  - ERROR: lua(injections): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid field at position 18
  - ERROR: verilog(highlights): ...0.6.1/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/0xsav7hsdbkgaqpwb44q17k62dsa47ha-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 14, found 12
  - ERROR: verilog(locals): ...0.6.1/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/0xsav7hsdbkgaqpwb44q17k62dsa47ha-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 14, found 12
  - ERROR: verilog(folds): ...0.6.1/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/0xsav7hsdbkgaqpwb44q17k62dsa47ha-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 14, found 12
  - ERROR: verilog(injections): ...0.6.1/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/0xsav7hsdbkgaqpwb44q17k62dsa47ha-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 14, found 12
  - ERROR: kotlin(highlights): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 4400
  - ERROR: kotlin(folds): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 4
  - ERROR: markdown(highlights): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 409
  - ERROR: markdown(folds): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 51
  - ERROR: markdown(injections): ...ed-0.6.1/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 39
```
