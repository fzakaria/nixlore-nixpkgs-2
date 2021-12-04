From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 11:53:58 +0000
Message-ID: <147658.c986015278@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-986015278
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given this `shell.nix` file:
>
> ```nix
> { pkgs ? import <nixpkgs> { } }:
> let
>   neovim = pkgs.wrapNeovim pkgs.neovim-unwrapped {
>     configure.packages.plugins.start = with pkgs.vimPlugins; [
>       (nvim-treesitter.withPlugins (_: pkgs.tree-sitter.allGrammars))
>     ];
>   };
> in
> pkgs.mkShell {
>   buildInputs = with pkgs; [
>     neovim
>   ];
> }
> ```
>
> this is what
>
> ```shell
> nix-shell --pure --run "nvim -c 'checkhealth treesitter nvim_treesitter'"
> ```
>
> prints:
>
> ```
> 
> nvim_treesitter: health#nvim_treesitter#check
> ========================================================================
> ## Installation
>   - WARNING: `tree-sitter` executable not found (parser generator, only needed for :TSInstallFromGrammar, not required for :TSInstall)
>   - WARNING: `node` executable not found (only needed for :TSInstallFromGrammar, not required for :TSInstall)
>   - ERROR: `git` executable not found.
>     - ADVICE:
>       - Install it with your package manager.
>       - Check that your `$PATH` is set correctly.
>   - OK: `gcc` executable found. Selected from { "gcc", "cc", "gcc", "clang", "cl" }
>   - OK: Neovim was compiled with tree-sitter runtime ABI version 13 (required >=13). Parsers must be compatible with runtime ABI.
> 
> ## Parser/Features H L F I J
>   - ERROR: fennel(highlights): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: error at position 551
>   - ERROR: fennel(locals): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: error at position 235
>   - ERROR: verilog(highlights): ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 13, found 12
>   - ERROR: verilog(locals): ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 13, found 12
>   - ERROR: verilog(folds): ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 13, found 12
>   - ERROR: verilog(injections): ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 13, found 12
>   - ERROR: cpp(highlights): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 3163
>   - ERROR: cpp(locals): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 1799
>   - ERROR: zig(highlights): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 1012
>   - ERROR: c_sharp(highlights): ...ed-0.6.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: error at position 5112
> 
> vim.treesitter: require("vim.treesitter.health").check()
> ========================================================================
>   - INFO: Runtime ABI version : 13
>   - ERROR: Impossible to load parser for agda: ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/agda.so: supported between 13 and 13, found 10
>   - OK: Loaded parser for bash: ABI version 13
>   - OK: Loaded parser for beancount: ABI version 13
>   - OK: Loaded parser for c: ABI version 13
>   - OK: Loaded parser for c_sharp: ABI version 13
>   - OK: Loaded parser for clojure: ABI version 13
>   - OK: Loaded parser for comment: ABI version 13
>   - OK: Loaded parser for cpp: ABI version 13
>   - OK: Loaded parser for css: ABI version 13
>   - OK: Loaded parser for dart: ABI version 13
>   - OK: Loaded parser for dot: ABI version 13
>   - OK: Loaded parser for elisp: ABI version 13
>   - OK: Loaded parser for embedded_template: ABI version 13
>   - OK: Loaded parser for fennel: ABI version 13
>   - OK: Loaded parser for fish: ABI version 13
>   - ERROR: Impossible to load parser for fluent: ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/fluent.so: supported between 13 and 13, found 8
>   - OK: Loaded parser for go: ABI version 13
>   - OK: Loaded parser for haskell: ABI version 13
>   - OK: Loaded parser for html: ABI version 13
>   - OK: Loaded parser for java: ABI version 13
>   - OK: Loaded parser for javascript: ABI version 13
>   - OK: Loaded parser for jsdoc: ABI version 13
>   - OK: Loaded parser for json: ABI version 13
>   - OK: Loaded parser for julia: ABI version 13
>   - OK: Loaded parser for latex: ABI version 13
>   - OK: Loaded parser for lua: ABI version 13
>   - OK: Loaded parser for make: ABI version 13
>   - OK: Loaded parser for markdown: ABI version 13
>   - OK: Loaded parser for nix: ABI version 13
>   - OK: Loaded parser for norg: ABI version 13
>   - OK: Loaded parser for ocaml: ABI version 13
>   - OK: Loaded parser for ocaml_interface: ABI version 13
>   - OK: Loaded parser for php: ABI version 13
>   - OK: Loaded parser for python: ABI version 13
>   - OK: Loaded parser for ql: ABI version 13
>   - OK: Loaded parser for regex: ABI version 13
>   - OK: Loaded parser for rst: ABI version 13
>   - OK: Loaded parser for ruby: ABI version 13
>   - OK: Loaded parser for rust: ABI version 13
>   - OK: Loaded parser for scala: ABI version 13
>   - OK: Loaded parser for svelte: ABI version 13
>   - ERROR: Impossible to load parser for swift: ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/swift.so: supported between 13 and 13, found 10
>   - OK: Loaded parser for toml: ABI version 13
>   - OK: Loaded parser for tsq: ABI version 13
>   - OK: Loaded parser for tsx: ABI version 13
>   - OK: Loaded parser for typescript: ABI version 13
>   - ERROR: Impossible to load parser for verilog: ...0.6.0/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/9l3zjb7zidrzyrq165xha3sihr60j2zm-vim-pack-dir/pack/plugins/start/nvim-treesitter/parser/verilog.so: supported between 13 and 13, found 12
>   - OK: Loaded parser for vim: ABI version 13
>   - OK: Loaded parser for yaml: ABI version 13
>   - OK: Loaded parser for zig: ABI version 13
> ```
>
> By some weird reason the table of working grammars is not rendered, but that how it looks on my setup configuring the grammars in exactly the same way:
>
> ```
> ## Parser/Features H L F I J
>   - svelte         x . ✓ ✓ ✓ 
>   - ruby           ✓ ✓ ✓ ✓ ✓ 
>   - cpp            x x ✓ ✓ ✓ 
>   - bash           ✓ ✓ ✓ . ✓ 
>   - latex          ✓ . ✓ . ✓ 
>   - fish           ✓ ✓ ✓ ✓ ✓ 
>   - php            ✓ ✓ ✓ ✓ ✓ 
>   - java           ✓ ✓ . ✓ ✓ 
>   - html           ✓ ✓ ✓ ✓ ✓ 
>   - css            ✓ . ✓ ✓ ✓ 
>   - ocaml          ✓ ✓ ✓ . ✓ 
>   - c              ✓ ✓ ✓ ✓ ✓ 
>   - go             ✓ ✓ ✓ ✓ ✓ 
>   - ocaml_interface✓ ✓ ✓ . ✓ 
>   - c_sharp        ✓ ✓ ✓ . ✓ 
>   - typescript     ✓ ✓ ✓ ✓ ✓ 
>   - tsx            ✓ ✓ ✓ ✓ ✓ 
>   - haskell        ✓ . . . ✓ 
>   - scala          ✓ . ✓ . ✓ 
>   - dart           ✓ ✓ . ✓ ✓ 
>   - toml           ✓ ✓ ✓ ✓ ✓ 
>   - rst            ✓ ✓ . . ✓ 
>   - fennel         x x . . ✓ 
>   - javascript     ✓ ✓ ✓ ✓ ✓ 
>   - vim            ✓ ✓ . . ✓ 
>   - regex          ✓ . . . . 
>   - zig            x . ✓ ✓ ✓ 
>   - julia          ✓ ✓ ✓ ✓ ✓ 
>   - clojure        ✓ ✓ ✓ . ✓ 
>   - comment        ✓ . . . . 
>   - yaml           ✓ ✓ ✓ ✓ ✓ 
>   - jsdoc          ✓ . . . . 
>   - nix            ✓ ✓ ✓ . ✓ 
>   - verilog        x x x . x 
>   - json           ✓ ✓ ✓ ✓ . 
>   - lua            ✓ ✓ ✓ ✓ ✓ 
>   - rust           ✓ ✓ ✓ ✓ ✓ 
>   - dot            ✓ . . . ✓ 
>   - ql             ✓ ✓ . ✓ ✓ 
>   - python         ✓ ✓ ✓ ✓ ✓ 
> 
>  Legend: H[ighlight], L[ocals], F[olds], I[ndents], In[j]ections
>          +) multiple parsers found, only one will be used
>          x) errors found in the query, try to run :TSUpdate {lang}
> ```
you are including the grammars, the problem occurs when you compile the grammars yourself
