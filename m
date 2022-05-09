From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Mon, 09 May 2022 07:04:04 +0000
Message-ID: <172096.c1120719070@nixpkgs.nixlore.dev>
In-Reply-To: <172096@nixpkgs.nixlore.dev>
References: <172096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172096#issuecomment-1120719070
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed several changes that only change the host from which a package is loaded but not the version number, e.g.
```diff
@@ -766,7 +766,7 @@ buildLuarocksPackage {
   pname = "lrexlib-gnu";
   version = "2.9.1-1";
   knownRockspec = (fetchurl {
-    url    = "https://luafr.org/luarocks/lrexlib-gnu-2.9.1-1.rockspec";
+    url    = "https://luarocks.org/lrexlib-gnu-2.9.1-1.rockspec";
     sha256 = "1jfjxh26iwsavipkwmscwv52l77qxzvibfmlvpskcpawyii7xcw8";
   }).outPath;
   src = fetchgit ( removeAttrs (builtins.fromJSON ''{
```
@teto git blame says the update script is written by you: is this behaviour intended?

I have run nixpkgs-review but it reports several build failures:

1087 packages failed to build (klick to show)
- gnvim
- lua51Packages.libluv
- lua51Packages.lua-lsp
- lua51Packages.luv
- lua51Packages.nvim-client
- lua51Packages.readline
- lua52Packages.lua-lsp
- lua52Packages.luv
- lua52Packages.nvim-client
- lua52Packages.readline
- lua53Packages.lua-lsp
- lua53Packages.luv
- lua53Packages.nvim-client
- lua53Packages.readline
- luajitPackages.lua-lsp
- luajitPackages.luv
- luajitPackages.nvim-client
- luajitPackages.readline
- neovim
- neovim-qt
- neovim-qt-unwrapped
- neovim-remote
- neovim-unwrapped
- nvimpager
- vimPlugins.BetterLua-vim
- vimPlugins.BufOnly-vim
- vimPlugins.CheckAttach
- vimPlugins.Colour-Sampler-Pack
- vimPlugins.Coqtail
- vimPlugins.DoxygenToolkit-vim
- vimPlugins.FTerm-nvim
- vimPlugins.FixCursorHold-nvim
- vimPlugins.Improved-AnsiEsc
- vimPlugins.Jenkinsfile-vim-syntax
- vimPlugins.LanguageClient-neovim
- vimPlugins.LanguageTool-nvim
- vimPlugins.LeaderF
- vimPlugins.MatchTagAlways
- vimPlugins.Navigator-nvim
- vimPlugins.NeoSolarized
- vimPlugins.NrrwRgn
- vimPlugins.PreserveNoEOL
- vimPlugins.QFEnter
- vimPlugins.Recover-vim
- vimPlugins.Rename
- vimPlugins.ReplaceWithRegister
- vimPlugins.SchemaStore-nvim
- vimPlugins.Shade-nvim
- vimPlugins.ShowMultiBase
- vimPlugins.SimpylFold
- vimPlugins.SpaceCamp
- vimPlugins.SpaceVim
- vimPlugins.Spacegray-vim
- vimPlugins.SudoEdit-vim
- vimPlugins.TrueZen-nvim
- vimPlugins.VimCompletesMe
- vimPlugins.VimOrganizer
- vimPlugins.Vundle-vim
- vimPlugins.YUNOcommit-vim
- vimPlugins.YankRing-vim
- vimPlugins.YouCompleteMe
- vimPlugins.a-vim
- vimPlugins.ack-vim
- vimPlugins.acp
- vimPlugins.aerial-nvim
- vimPlugins.agda-vim
- vimPlugins.alchemist-vim
- vimPlugins.ale
- vimPlugins.align
- vimPlugins.aniseed
- vimPlugins.ansible-vim
- vimPlugins.antonys-macro-repeater
- vimPlugins.arcanist-vim
- vimPlugins.argtextobj-vim
- vimPlugins.async-vim
- vimPlugins.asyncomplete-lsp-vim
- vimPlugins.asyncomplete-vim
- vimPlugins.asyncrun-vim
- vimPlugins.asynctasks-vim
- vimPlugins.ats-vim
- vimPlugins.aurora
- vimPlugins.auto-git-diff
- vimPlugins.auto-pairs
- vimPlugins.auto-session
- vimPlugins.autoload_cscope-vim
- vimPlugins.awesome-vim-colorschemes
- vimPlugins.ayu-vim
- vimPlugins.barbar-nvim
- vimPlugins.base16-vim
- vimPlugins.bats-vim
- vimPlugins.bclose-vim
- vimPlugins.better-escape-nvim
- vimPlugins.bitbake-vim
- vimPlugins.blueballs-neovim
- vimPlugins.bracey-vim
- vimPlugins.brainfuck-vim
- vimPlugins.bufdelete-nvim
- vimPlugins.bufexplorer
- vimPlugins.bufferline-nvim
- vimPlugins.calendar-vim
- vimPlugins.camelcasemotion
- vimPlugins.catppuccin-nvim
- vimPlugins.caw-vim
- vimPlugins.chad
- vimPlugins.changeColorScheme-vim
- vimPlugins.cheatsheet-nvim
- vimPlugins.ci_dark
- vimPlugins.circles-nvim
- vimPlugins.clang_complete
- vimPlugins.clever-f-vim
- vimPlugins.clighter8
- vimPlugins.cmd-parser-nvim
- vimPlugins.cmp-buffer
- vimPlugins.cmp-calc
- vimPlugins.cmp-cmdline
- vimPlugins.cmp-conjure
- vimPlugins.cmp-emoji
- vimPlugins.cmp-latex-symbols
- vimPlugins.cmp-nvim-lsp
- vimPlugins.cmp-nvim-lsp-document-symbol
- vimPlugins.cmp-nvim-lua
- vimPlugins.cmp-nvim-ultisnips
- vimPlugins.cmp-omni
- vimPlugins.cmp-pandoc-references
- vimPlugins.cmp-path
- vimPlugins.cmp-spell
- vimPlugins.cmp-tabnine
- vimPlugins.cmp-tmux
- vimPlugins.cmp-treesitter
- vimPlugins.cmp-under-comparator
- vimPlugins.cmp-vsnip
- vimPlugins.cmp_luasnip
- vimPlugins.coc-clangd
- vimPlugins.coc-clap
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-denite
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-fzf
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-lua
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-neco
- vimPlugins.coc-nvim
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-stylelint
- vimPlugins.coc-svelte
- vimPlugins.coc-tabnine
- vimPlugins.coc-tailwindcss
- vimPlugins.coc-texlab
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-ultisnips
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vimPlugins.codi-vim
- vimPlugins.colorbuddy-nvim
- vimPlugins.colorizer
- vimPlugins.command-t
- vimPlugins.comment-nvim
- vimPlugins.committia-vim
- vimPlugins.compe-conjure
- vimPlugins.compe-latex-symbols
- vimPlugins.compe-tabnine
- vimPlugins.compe-zsh
- vimPlugins.completion-buffers
- vimPlugins.completion-nvim
- vimPlugins.completion-tabnine
- vimPlugins.completion-treesitter
- vimPlugins.concealedyank-vim
- vimPlugins.conflict-marker-vim
- vimPlugins.conjure
- vimPlugins.context_filetype-vim
- vimPlugins.copilot-vim
- vimPlugins.coq-vim
- vimPlugins.coq_nvim
- vimPlugins.cosco-vim
- vimPlugins.cpsm
- vimPlugins.crates-nvim
- vimPlugins.csapprox
- vimPlugins.csv-vim
- vimPlugins.ctrlp-cmatcher
- vimPlugins.ctrlp-py-matcher
- vimPlugins.ctrlp-vim
- vimPlugins.ctrlp-z
- vimPlugins.dart-vim-plugin
- vimPlugins.dashboard-nvim
- vimPlugins.defx-git
- vimPlugins.defx-icons
- vimPlugins.defx-nvim
- vimPlugins.delimitMate
- vimPlugins.denite-extra
- vimPlugins.denite-git
- vimPlugins.denite-nvim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-clang
- vimPlugins.deoplete-dictionary
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-github
- vimPlugins.deoplete-go
- vimPlugins.deoplete-greek
- vimPlugins.deoplete-jedi
- vimPlugins.deoplete-julia
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-lsp
- vimPlugins.deoplete-notmuch
- vimPlugins.deoplete-nvim
- vimPlugins.deoplete-phpactor
- vimPlugins.deoplete-rust
- vimPlugins.deoplete-tabnine
- vimPlugins.deoplete-ternjs
- vimPlugins.deoplete-vim-lsp
- vimPlugins.deoplete-zsh
- vimPlugins.devdocs-vim
- vimPlugins.dhall-vim
- vimPlugins.diaglist-nvim
- vimPlugins.diagnostic-nvim
- vimPlugins.diffview-nvim
- vimPlugins.direnv-vim
- vimPlugins.doki-theme-vim
- vimPlugins.dracula-vim
- vimPlugins.dressing-nvim
- vimPlugins.echodoc-vim
- vimPlugins.edge
- vimPlugins.editorconfig-nvim
- vimPlugins.editorconfig-vim
- vimPlugins.elm-vim
- vimPlugins.elvish-vim
- vimPlugins.embark-vim
- vimPlugins.emmet-vim
- vimPlugins.emodeline
- vimPlugins.everforest
- vimPlugins.falcon
- vimPlugins.far-vim
- vimPlugins.fastfold
- vimPlugins.fcitx-vim
- vimPlugins.feline-nvim
- vimPlugins.fennel-vim
- vimPlugins.fern-vim
- vimPlugins.ferret
- vimPlugins.fidget-nvim
- vimPlugins.file-line
- vimPlugins.flake8-vim
- vimPlugins.float-preview-nvim
- vimPlugins.floating-nvim
- vimPlugins.floobits-neovim
- vimPlugins.formatter-nvim
- vimPlugins.forms
- vimPlugins.friendly-snippets
- vimPlugins.fruzzy
- vimPlugins.fugitive-gitlab-vim
- vimPlugins.futhark-vim
- vimPlugins.fwatch-nvim
- vimPlugins.fzf-checkout-vim
- vimPlugins.fzf-lsp-nvim
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.galaxyline-nvim
- vimPlugins.gen_tags-vim
- vimPlugins.gentoo-syntax
- vimPlugins.ghcid
- vimPlugins.ghcmod-vim
- vimPlugins.gina-vim
- vimPlugins.git-blame-nvim
- vimPlugins.git-messenger-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.gitignore-vim
- vimPlugins.gitlinker-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.gitv
- vimPlugins.gleam-vim
- vimPlugins.glow-nvim
- vimPlugins.golden-ratio
- vimPlugins.gotests-vim
- vimPlugins.goto-preview
- vimPlugins.goyo-vim
- vimPlugins.graphviz-vim
- vimPlugins.gruvbox
- vimPlugins.gruvbox-community
- vimPlugins.gruvbox-flat-nvim
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.gundo-vim
- vimPlugins.gv-vim
- vimPlugins.harpoon
- vimPlugins.haskell-vim
- vimPlugins.hasksyn
- vimPlugins.hiPairs
- vimPlugins.himalaya-vim
- vimPlugins.hlint-refactor-vim
- vimPlugins.hologram-nvim
- vimPlugins.hoon-vim
- vimPlugins.hop-nvim
- vimPlugins.hotpot-nvim
- vimPlugins.i3config-vim
- vimPlugins.iceberg-vim
- vimPlugins.idris-vim
- vimPlugins.idris2-vim
- vimPlugins.impatient-nvim
- vimPlugins.increment-activator
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.incsearch-vim
- vimPlugins.indent-blankline-nvim
- vimPlugins.indentLine
- vimPlugins.inkpot
- vimPlugins.intero-neovim
- vimPlugins.investigate-vim
- vimPlugins.iosvkem
- vimPlugins.ir_black
- vimPlugins.is-vim
- vimPlugins.jdaddy-vim
- vimPlugins.jedi-vim
- vimPlugins.jellybeans-nvim
- vimPlugins.jellybeans-vim
- vimPlugins.jq-vim
- vimPlugins.jsonc-vim
- vimPlugins.julia-vim
- vimPlugins.kanagawa-nvim
- vimPlugins.kommentary
- vimPlugins.kotlin-vim
- vimPlugins.lalrpop-vim
- vimPlugins.last256
- vimPlugins.latex-box
- vimPlugins.lazygit-nvim
- vimPlugins.lean-nvim
- vimPlugins.lean-vim
- vimPlugins.lens-vim
- vimPlugins.lessspace-vim
- vimPlugins.lexima-vim
- vimPlugins.lf-vim
- vimPlugins.lh-brackets
- vimPlugins.lh-vim-lib
- vimPlugins.lightline-ale
- vimPlugins.lightline-bufferline
- vimPlugins.lightline-gruvbox-vim
- vimPlugins.lightline-lsp
- vimPlugins.lightline-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.limelight-vim
- vimPlugins.lingua-franca-vim
- vimPlugins.lir-nvim
- vimPlugins.lispdocs-nvim
- vimPlugins.litee-calltree-nvim
- vimPlugins.litee-filetree-nvim
- vimPlugins.litee-nvim
- vimPlugins.litee-symboltree-nvim
- vimPlugins.lsp-colors-nvim
- vimPlugins.lsp-rooter-nvim
- vimPlugins.lsp-status-nvim
- vimPlugins.lsp_extensions-nvim
- vimPlugins.lsp_lines-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lspkind-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lua-dev-nvim
- vimPlugins.lualine-lsp-progress
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.luatab-nvim
- vimPlugins.lush-nvim
- vimPlugins.lushtags
- vimPlugins.markdown-preview-nvim
- vimPlugins.marks-nvim
- vimPlugins.matchit-zip
- vimPlugins.material-nvim
- vimPlugins.mattn-calendar-vim
- vimPlugins.mayansmoke
- vimPlugins.meson
- vimPlugins.mini-nvim
- vimPlugins.minimap-vim
- vimPlugins.minsnip-nvim
- vimPlugins.mkdir-nvim
- vimPlugins.mkdx
- vimPlugins.molokai
- vimPlugins.mru
- vimPlugins.ncm2
- vimPlugins.ncm2-bufword
- vimPlugins.ncm2-cssomni
- vimPlugins.ncm2-dictionary
- vimPlugins.ncm2-github
- vimPlugins.ncm2-html-subscope
- vimPlugins.ncm2-jedi
- vimPlugins.ncm2-markdown-subscope
- vimPlugins.ncm2-neoinclude
- vimPlugins.ncm2-neosnippet
- vimPlugins.ncm2-path
- vimPlugins.ncm2-syntax
- vimPlugins.ncm2-tagprefix
- vimPlugins.ncm2-tmux
- vimPlugins.ncm2-ultisnips
- vimPlugins.ncm2-vim
- vimPlugins.neco-ghc
- vimPlugins.neco-look
- vimPlugins.neco-syntax
- vimPlugins.neco-vim
- vimPlugins.neocomplete-vim
- vimPlugins.neodark-vim
- vimPlugins.neoformat
- vimPlugins.neogit
- vimPlugins.neoinclude-vim
- vimPlugins.neomake
- vimPlugins.neomru-vim
- vimPlugins.neon
- vimPlugins.neorg
- vimPlugins.neoscroll-nvim
- vimPlugins.neosnippet-snippets
- vimPlugins.neosnippet-vim
- vimPlugins.neoterm
- vimPlugins.neovim-ayu
- vimPlugins.neovim-fuzzy
- vimPlugins.neovim-sensible
- vimPlugins.neoyank-vim
- vimPlugins.nerdcommenter
- vimPlugins.nerdtree
- vimPlugins.nerdtree-git-plugin
- vimPlugins.neuron-nvim
- vimPlugins.neuron-vim
- vimPlugins.nginx-vim
- vimPlugins.nightfox-nvim
- vimPlugins.nim-vim
- vimPlugins.nlua-nvim
- vimPlugins.nnn-vim
- vimPlugins.nord-nvim
- vimPlugins.nord-vim
- vimPlugins.nordic-nvim
- vimPlugins.nterm-nvim
- vimPlugins.nui-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.numb-nvim
- vimPlugins.nvcode-color-schemes-vim
- vimPlugins.nvim-ale-diagnostic
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-bufdel
- vimPlugins.nvim-cm-racer
- vimPlugins.nvim-cmp
- vimPlugins.nvim-code-action-menu
- vimPlugins.nvim-colorizer-lua
- vimPlugins.nvim-comment
- vimPlugins.nvim-compe
- vimPlugins.nvim-completion-manager
- vimPlugins.nvim-cursorline
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-dap-virtual-text
- vimPlugins.nvim-expand-expr
- vimPlugins.nvim-fzf
- vimPlugins.nvim-fzf-commands
- vimPlugins.nvim-gdb
- vimPlugins.nvim-gps
- vimPlugins.nvim-highlite
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-hs-vim
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-jqx
- vimPlugins.nvim-lightbulb
- vimPlugins.nvim-lightline-lsp
- vimPlugins.nvim-lint
- vimPlugins.nvim-lsp-ts-utils
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-lsputils
- vimPlugins.nvim-metals
- vimPlugins.nvim-neoclip-lua
- vimPlugins.nvim-nonicons
- vimPlugins.nvim-notify
- vimPlugins.nvim-peekup
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-solarized-lua
- vimPlugins.nvim-spectre
- vimPlugins.nvim-terminal-lua
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-context
- vimPlugins.nvim-treesitter-pyfold
- vimPlugins.nvim-treesitter-refactor
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-ts-autotag
- vimPlugins.nvim-ts-context-commentstring
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvim-web-devicons
- vimPlugins.nvim-whichkey-setup-lua
- vimPlugins.nvim-yarp
- vimPlugins.nvim_context_vt
- vimPlugins.nvimdev-nvim
- vimPlugins.oceanic-material
- vimPlugins.oceanic-next
- vimPlugins.octo-nvim
- vimPlugins.one-nvim
- vimPlugins.onedark-nvim
- vimPlugins.onedark-vim
- vimPlugins.onedarkpro-nvim
- vimPlugins.onehalf
- vimPlugins.open-browser-github-vim
- vimPlugins.open-browser-vim
- vimPlugins.orgmode
- vimPlugins.package-info-nvim
- vimPlugins.packer-nvim
- vimPlugins.palenight-vim
- vimPlugins.papercolor-theme
- vimPlugins.pear-tree
- vimPlugins.pears-nvim
- vimPlugins.peskcolor-vim
- vimPlugins.pgsql-vim
- vimPlugins.pig-vim
- vimPlugins.plantuml-syntax
- vimPlugins.playground
- vimPlugins.plenary-nvim
- vimPlugins.pony-vim-syntax
- vimPlugins.popfix
- vimPlugins.popup-nvim
- vimPlugins.presence-nvim
- vimPlugins.presenting-vim
- vimPlugins.prev_indent
- vimPlugins.project-nvim
- vimPlugins.psc-ide-vim
- vimPlugins.pure-lua
- vimPlugins.purescript-vim
- vimPlugins.python-mode
- vimPlugins.python-syntax
- vimPlugins.pywal-nvim
- vimPlugins.quick-scope
- vimPlugins.quickfix-reflector-vim
- vimPlugins.quickfixstatus
- vimPlugins.rainbow
- vimPlugins.rainbow_parentheses-vim
- vimPlugins.random-vim
- vimPlugins.range-highlight-nvim
- vimPlugins.ranger-vim
- vimPlugins.rcshell-vim
- vimPlugins.readline-vim
- vimPlugins.refactoring-nvim
- vimPlugins.registers-nvim
- vimPlugins.renamer-nvim
- vimPlugins.rest-nvim
- vimPlugins.riv-vim
- vimPlugins.rnvimr
- vimPlugins.robotframework-vim
- vimPlugins.ron-vim
- vimPlugins.rose-pine
- vimPlugins.rspec-vim
- vimPlugins.rtorrent-syntax-file
- vimPlugins.rust-tools-nvim
- vimPlugins.rust-vim
- vimPlugins.sad-vim
- vimPlugins.salt-vim
- vimPlugins.scrollbar-nvim
- vimPlugins.securemodelines
- vimPlugins.self
- vimPlugins.semantic-highlight-vim
- vimPlugins.semshi
- vimPlugins.seoul256-vim
- vimPlugins.shabadou-vim
- vimPlugins.sideways-vim
- vimPlugins.skim
- vimPlugins.skim-vim
- vimPlugins.sky-color-clock-vim
- vimPlugins.slimv
- vimPlugins.smartpairs-vim
- vimPlugins.snap
- vimPlugins.snippets-nvim
- vimPlugins.sniprun
- vimPlugins.sonokai
- vimPlugins.sourcemap-vim
- vimPlugins.space-vim
- vimPlugins.spacevim
- vimPlugins.sparkup
- vimPlugins.specs-nvim
- vimPlugins.splice-vim
- vimPlugins.split-term-vim
- vimPlugins.splitjoin-vim
- vimPlugins.sqlite-lua
- vimPlugins.srcery-vim
- vimPlugins.sslsecure-vim
- vimPlugins.stabilize-nvim
- vimPlugins.stan-vim
- vimPlugins.starsearch-vim
- vimPlugins.statix
- vimPlugins.suda-vim
- vimPlugins.supertab
- vimPlugins.surround-nvim
- vimPlugins.sved
- vimPlugins.swift-vim
- vimPlugins.switch-vim
- vimPlugins.symbols-outline-nvim
- vimPlugins.syntastic
- vimPlugins.tabline-nvim
- vimPlugins.tabmerge
- vimPlugins.tabnine-vim
- vimPlugins.taboo-vim
- vimPlugins.tabpagebuffer-vim
- vimPlugins.tabular
- vimPlugins.tagalong-vim
- vimPlugins.tagbar
- vimPlugins.taglist-vim
- vimPlugins.targets-vim
- vimPlugins.taskwiki
- vimPlugins.tcomment_vim
- vimPlugins.telescope-asynctasks-nvim
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-coc-nvim
- vimPlugins.telescope-dap-nvim
- vimPlugins.telescope-file-browser-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-github-nvim
- vimPlugins.telescope-lsp-handlers-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-project-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-ui-select-nvim
- vimPlugins.telescope-ultisnips-nvim
- vimPlugins.telescope-vim-bookmarks-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.telescope-zoxide
- vimPlugins.tender-vim
- vimPlugins.terminus
- vimPlugins.termwrapper-nvim
- vimPlugins.tern_for_vim
- vimPlugins.tex-conceal-vim
- vimPlugins.thesaurus_query-vim
- vimPlugins.thumbnail-vim
- vimPlugins.timestamp-vim
- vimPlugins.tlib_vim
- vimPlugins.tmux-complete-vim
- vimPlugins.tmuxline-vim
- vimPlugins.todo-comments-nvim
- vimPlugins.todo-nvim
- vimPlugins.todo-txt-vim
- vimPlugins.toggleterm-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.traces-vim
- vimPlugins.train-nvim
- vimPlugins.tremor-vim
- vimPlugins.trouble-nvim
- vimPlugins.tslime-vim
- vimPlugins.tsuquyomi
- vimPlugins.tup
- vimPlugins.twilight-nvim
- vimPlugins.typescript-vim
- vimPlugins.ultisnips
- vimPlugins.undotree
- vimPlugins.unicode-vim
- vimPlugins.unite-vim
- vimPlugins.urlview-nvim
- vimPlugins.utl-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vader-vim
- vimPlugins.venn-nvim
- vimPlugins.verilog_systemverilog-vim
- vimPlugins.vifm-vim
- vimPlugins.vim-CtrlXA
- vimPlugins.vim-DetectSpellLang
- vimPlugins.vim-LanguageTool
- vimPlugins.vim-ReplaceWithRegister
- vimPlugins.vim-ReplaceWithSameIndentRegister
- vimPlugins.vim-SyntaxRange
- vimPlugins.vim-abolish
- vimPlugins.vim-addon-actions
- vimPlugins.vim-addon-async
- vimPlugins.vim-addon-background-cmd
- vimPlugins.vim-addon-commenting
- vimPlugins.vim-addon-completion
- vimPlugins.vim-addon-errorformats
- vimPlugins.vim-addon-goto-thing-at-cursor
- vimPlugins.vim-addon-local-vimrc
- vimPlugins.vim-addon-manager
- vimPlugins.vim-addon-mru
- vimPlugins.vim-addon-mw-utils
- vimPlugins.vim-addon-nix
- vimPlugins.vim-addon-other
- vimPlugins.vim-addon-php-manual
- vimPlugins.vim-addon-signs
- vimPlugins.vim-addon-sql
- vimPlugins.vim-addon-syntax-checker
- vimPlugins.vim-addon-toggle-buffer
- vimPlugins.vim-addon-xdebug
- vimPlugins.vim-after-object
- vimPlugins.vim-airline
- vimPlugins.vim-airline-clock
- vimPlugins.vim-airline-themes
- vimPlugins.vim-alias
- vimPlugins.vim-android
- vimPlugins.vim-anzu
- vimPlugins.vim-apm
- vimPlugins.vim-argumentative
- vimPlugins.vim-argwrap
- vimPlugins.vim-asterisk
- vimPlugins.vim-asymptote
- vimPlugins.vim-auto-save
- vimPlugins.vim-autoformat
- vimPlugins.vim-automkdir
- vimPlugins.vim-autoswap
- vimPlugins.vim-bazel
- vimPlugins.vim-bbye
- vimPlugins.vim-beancount
- vimPlugins.vim-better-whitespace
- vimPlugins.vim-bookmarks
- vimPlugins.vim-boxdraw
- vimPlugins.vim-bracketed-paste
- vimPlugins.vim-bsv
- vimPlugins.vim-buffergator
- vimPlugins.vim-bufferline
- vimPlugins.vim-bufkill
- vimPlugins.vim-capslock
- vimPlugins.vim-carbon-now-sh
- vimPlugins.vim-ccls
- vimPlugins.vim-choosewin
- vimPlugins.vim-clang-format
- vimPlugins.vim-clap
- vimPlugins.vim-clojure-highlight
- vimPlugins.vim-clojure-static
- vimPlugins.vim-closer
- vimPlugins.vim-closetag
- vimPlugins.vim-code-dark
- vimPlugins.vim-codefmt
- vimPlugins.vim-coffee-script
- vimPlugins.vim-colemak
- vimPlugins.vim-colors-solarized
- vimPlugins.vim-colorschemes
- vimPlugins.vim-colorstepper
- vimPlugins.vim-commentary
- vimPlugins.vim-concourse
- vimPlugins.vim-cool
- vimPlugins.vim-cpp-enhanced-highlight
- vimPlugins.vim-crates
- vimPlugins.vim-csharp
- vimPlugins.vim-css-color
- vimPlugins.vim-cue
- vimPlugins.vim-cursorword
- vimPlugins.vim-cute-python
- vimPlugins.vim-dadbod
- vimPlugins.vim-dadbod-completion
- vimPlugins.vim-dadbod-ui
- vimPlugins.vim-dasht
- vimPlugins.vim-deus
- vimPlugins.vim-devicons
- vimPlugins.vim-diminactive
- vimPlugins.vim-dirdiff
- vimPlugins.vim-dirvish
- vimPlugins.vim-dirvish-git
- vimPlugins.vim-dispatch
- vimPlugins.vim-dispatch-neovim
- vimPlugins.vim-docbk
- vimPlugins.vim-docbk-snippets
- vimPlugins.vim-easy-align
- vimPlugins.vim-easyescape
- vimPlugins.vim-easygit
- vimPlugins.vim-easymotion
- vimPlugins.vim-easytags
- vimPlugins.vim-eighties
- vimPlugins.vim-elixir
- vimPlugins.vim-elm-syntax
- vimPlugins.vim-emoji
- vimPlugins.vim-endwise
- vimPlugins.vim-erlang-compiler
- vimPlugins.vim-erlang-omnicomplete
- vimPlugins.vim-erlang-runtime
- vimPlugins.vim-erlang-tags
- vimPlugins.vim-eunuch
- vimPlugins.vim-exchange
- vimPlugins.vim-expand-region
- vimPlugins.vim-extradite
- vimPlugins.vim-fetch
- vimPlugins.vim-fireplace
- vimPlugins.vim-fish
- vimPlugins.vim-flagship
- vimPlugins.vim-flake8
- vimPlugins.vim-flatbuffers
- vimPlugins.vim-floaterm
- vimPlugins.vim-flog
- vimPlugins.vim-flutter
- vimPlugins.vim-fsharp
- vimPlugins.vim-ft-diff_fold
- vimPlugins.vim-fubitive
- vimPlugins.vim-fugitive
- vimPlugins.vim-fzf-coauthorship
- vimPlugins.vim-gh-line
- vimPlugins.vim-ghost
- vimPlugins.vim-gist
- vimPlugins.vim-gista
- vimPlugins.vim-git
- vimPlugins.vim-gitbranch
- vimPlugins.vim-gitgutter
- vimPlugins.vim-github-dashboard
- vimPlugins.vim-glsl
- vimPlugins.vim-gnupg
- vimPlugins.vim-go
- vimPlugins.vim-grammarous
- vimPlugins.vim-graphql
- vimPlugins.vim-grepper
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-gui-position
- vimPlugins.vim-gutentags
- vimPlugins.vim-hardtime
- vimPlugins.vim-haskell-module-name
- vimPlugins.vim-haskellConcealPlus
- vimPlugins.vim-haskellconceal
- vimPlugins.vim-hcl
- vimPlugins.vim-hdevtools
- vimPlugins.vim-helm
- vimPlugins.vim-hexokinase
- vimPlugins.vim-hier
- vimPlugins.vim-highlightedyank
- vimPlugins.vim-hindent
- vimPlugins.vim-hocon
- vimPlugins.vim-hoogle
- vimPlugins.vim-html-template-literals
- vimPlugins.vim-husk
- vimPlugins.vim-hybrid
- vimPlugins.vim-hybrid-material
- vimPlugins.vim-iced-coffee-script
- vimPlugins.vim-illuminate
- vimPlugins.vim-indent-guides
- vimPlugins.vim-indent-object
- vimPlugins.vim-indentwise
- vimPlugins.vim-indexed-search
- vimPlugins.vim-ipython
- vimPlugins.vim-jack-in
- vimPlugins.vim-janah
- vimPlugins.vim-javacomplete2
- vimPlugins.vim-javascript
- vimPlugins.vim-javascript-syntax
- vimPlugins.vim-jinja
- vimPlugins.vim-jsbeautify
- vimPlugins.vim-jsdoc
- vimPlugins.vim-json
- vimPlugins.vim-jsonnet
- vimPlugins.vim-jsx-pretty
- vimPlugins.vim-jsx-typescript
- vimPlugins.vim-kitty-navigator
- vimPlugins.vim-lastplace
- vimPlugins.vim-latex-live-preview
- vimPlugins.vim-lawrencium
- vimPlugins.vim-leader-guide
- vimPlugins.vim-lean
- vimPlugins.vim-ledger
- vimPlugins.vim-lfe
- vimPlugins.vim-lightline-coc
- vimPlugins.vim-lion
- vimPlugins.vim-liquid
- vimPlugins.vim-localvimrc
- vimPlugins.vim-logreview
- vimPlugins.vim-loves-dafny
- vimPlugins.vim-lsc
- vimPlugins.vim-lsp
- vimPlugins.vim-lsp-cxx-highlight
- vimPlugins.vim-lua
- vimPlugins.vim-maktaba
- vimPlugins.vim-manpager
- vimPlugins.vim-markbar
- vimPlugins.vim-markdown
- vimPlugins.vim-markdown-composer
- vimPlugins.vim-markdown-toc
- vimPlugins.vim-matchup
- vimPlugins.vim-mergetool
- vimPlugins.vim-merginal
- vimPlugins.vim-metamath
- vimPlugins.vim-misc
- vimPlugins.vim-monokai
- vimPlugins.vim-monokai-pro
- vimPlugins.vim-move
- vimPlugins.vim-mucomplete
- vimPlugins.vim-multiple-cursors
- vimPlugins.vim-mundo
- vimPlugins.vim-mustache-handlebars
- vimPlugins.vim-nerdtree-syntax-highlight
- vimPlugins.vim-nerdtree-tabs
- vimPlugins.vim-nftables
- vimPlugins.vim-niceblock
- vimPlugins.vim-ninja-feet
- vimPlugins.vim-nix
- vimPlugins.vim-nixhash
- vimPlugins.vim-noctu
- vimPlugins.vim-nong-theme
- vimPlugins.vim-numbertoggle
- vimPlugins.vim-obsession
- vimPlugins.vim-ocaml
- vimPlugins.vim-one
- vimPlugins.vim-opencl
- vimPlugins.vim-operator-replace
- vimPlugins.vim-operator-surround
- vimPlugins.vim-operator-user
- vimPlugins.vim-orgmode
- vimPlugins.vim-ormolu
- vimPlugins.vim-osc52
- vimPlugins.vim-oscyank
- vimPlugins.vim-over
- vimPlugins.vim-packer
- vimPlugins.vim-pager
- vimPlugins.vim-pandoc
- vimPlugins.vim-pandoc-after
- vimPlugins.vim-pandoc-syntax
- vimPlugins.vim-parinfer
- vimPlugins.vim-pasta
- vimPlugins.vim-pathogen
- vimPlugins.vim-peekaboo
- vimPlugins.vim-pencil
- vimPlugins.vim-phabricator
- vimPlugins.vim-pico8-syntax
- vimPlugins.vim-plug
- vimPlugins.vim-plugin-AnsiEsc
- vimPlugins.vim-polyglot
- vimPlugins.vim-pony
- vimPlugins.vim-poweryank
- vimPlugins.vim-prettier
- vimPlugins.vim-prettyprint
- vimPlugins.vim-prisma
- vimPlugins.vim-projectionist
- vimPlugins.vim-prosession
- vimPlugins.vim-protobuf
- vimPlugins.vim-ps1
- vimPlugins.vim-pug
- vimPlugins.vim-puppet
- vimPlugins.vim-python-pep8-indent
- vimPlugins.vim-qf
- vimPlugins.vim-qlist
- vimPlugins.vim-qml
- vimPlugins.vim-quickrun
- vimPlugins.vim-racer
- vimPlugins.vim-racket
- vimPlugins.vim-ragtag
- vimPlugins.vim-rails
- vimPlugins.vim-reasonml
- vimPlugins.vim-repeat
- vimPlugins.vim-rhubarb
- vimPlugins.vim-rooter
- vimPlugins.vim-rsi
- vimPlugins.vim-ruby
- vimPlugins.vim-salve
- vimPlugins.vim-sandwich
- vimPlugins.vim-sayonara
- vimPlugins.vim-scala
- vimPlugins.vim-scouter
- vimPlugins.vim-scriptease
- vimPlugins.vim-search-pulse
- vimPlugins.vim-sensible
- vimPlugins.vim-sexp
- vimPlugins.vim-sexp-mappings-for-regular-people
- vimPlugins.vim-shellcheck
- vimPlugins.vim-signature
- vimPlugins.vim-signify
- vimPlugins.vim-simpledb
- vimPlugins.vim-slash
- vimPlugins.vim-sleuth
- vimPlugins.vim-slime
- vimPlugins.vim-smali
- vimPlugins.vim-smalls
- vimPlugins.vim-smoothie
- vimPlugins.vim-smt2
- vimPlugins.vim-sneak
- vimPlugins.vim-snipmate
- vimPlugins.vim-snippets
- vimPlugins.vim-solidity
- vimPlugins.vim-sort-motion
- vimPlugins.vim-sourcetrail
- vimPlugins.vim-speeddating
- vimPlugins.vim-spirv
- vimPlugins.vim-startify
- vimPlugins.vim-startuptime
- vimPlugins.vim-strip-trailing-whitespace
- vimPlugins.vim-stylish-haskell
- vimPlugins.vim-stylishask
- vimPlugins.vim-subversive
- vimPlugins.vim-surround
- vimPlugins.vim-svelte
- vimPlugins.vim-swap
- vimPlugins.vim-table-mode
- vimPlugins.vim-tabpagecd
- vimPlugins.vim-tbone
- vimPlugins.vim-terraform
- vimPlugins.vim-terraform-completion
- vimPlugins.vim-test
- vimPlugins.vim-textobj-comment
- vimPlugins.vim-textobj-entire
- vimPlugins.vim-textobj-function
- vimPlugins.vim-textobj-haskell
- vimPlugins.vim-textobj-multiblock
- vimPlugins.vim-textobj-user
- vimPlugins.vim-textobj-variable-segment
- vimPlugins.vim-themis
- vimPlugins.vim-tmux
- vimPlugins.vim-tmux-clipboard
- vimPlugins.vim-tmux-focus-events
- vimPlugins.vim-tmux-navigator
- vimPlugins.vim-togglelist
- vimPlugins.vim-toml
- vimPlugins.vim-tpipeline
- vimPlugins.vim-trailing-whitespace
- vimPlugins.vim-tsx
- vimPlugins.vim-twig
- vimPlugins.vim-twiggy
- vimPlugins.vim-ultest
- vimPlugins.vim-unicoder
- vimPlugins.vim-unimpaired
- vimPlugins.vim-vagrant
- vimPlugins.vim-vinegar
- vimPlugins.vim-visual-increment
- vimPlugins.vim-visual-multi
- vimPlugins.vim-visualstar
- vimPlugins.vim-vp4
- vimPlugins.vim-vsnip
- vimPlugins.vim-vsnip-integ
- vimPlugins.vim-vue
- vimPlugins.vim-wakatime
- vimPlugins.vim-watchdogs
- vimPlugins.vim-wayland-clipboard
- vimPlugins.vim-which-key
- vimPlugins.vim-windowswap
- vimPlugins.vim-wordmotion
- vimPlugins.vim-wordy
- vimPlugins.vim-xdebug
- vimPlugins.vim-xkbswitch
- vimPlugins.vim-xtabline
- vimPlugins.vim-yaml
- vimPlugins.vim-yapf
- vimPlugins.vim2hs
- vimPlugins.vim2nix
- vimPlugins.vim_current_word
- vimPlugins.vimacs
- vimPlugins.vimade
- vimPlugins.vimagit
- vimPlugins.vimelette
- vimPlugins.vimfiler-vim
- vimPlugins.vimoutliner
- vimPlugins.vimpreviewpandoc
- vimPlugins.vimproc-vim
- vimPlugins.vimsence
- vimPlugins.vimshell-vim
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vimux
- vimPlugins.vimwiki
- vimPlugins.vis
- vimPlugins.vissort-vim
- vimPlugins.vista-vim
- vimPlugins.wal-vim
- vimPlugins.webapi-vim
- vimPlugins.which-key-nvim
- vimPlugins.wilder-nvim
- vimPlugins.wildfire-vim
- vimPlugins.winshift-nvim
- vimPlugins.wmgraphviz-vim
- vimPlugins.wombat256-vim
- vimPlugins.workflowish
- vimPlugins.wstrip-vim
- vimPlugins.xptemplate
- vimPlugins.xterm-color-table-vim
- vimPlugins.yats-vim
- vimPlugins.zeavim-vim
- vimPlugins.zen-mode-nvim
- vimPlugins.zenburn
- vimPlugins.zephyr-nvim
- vimPlugins.zig-vim
- vimPlugins.zoomwintab-vim
- vimPlugins.zoxide-vim
- vimacs

128 packages built (klick to show)
- abuild
- alpine-make-vm-image
- ani-cli
- anki
- ankisyncd
- apk-tools
- awesome
- celluloid
- curseradio
- ff2mpv
- haruna
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- jftui
- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.dkjson
- lua51Packages.gitsigns-nvim
- lua51Packages.inspect
- lua51Packages.ldoc
- lua51Packages.lua-resty-http
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- lua51Packages.lua-zlib
- lua51Packages.luacheck
- lua51Packages.luaevent
- lua51Packages.lualogging
- lua51Packages.luarepl
- lua51Packages.luasec
- lua51Packages.luasocket
- lua51Packages.luasql-sqlite3
- lua51Packages.penlight
- lua51Packages.plenary-nvim
- lua51Packages.rapidjson
- lua51Packages.std-_debug
- lua51Packages.std-normalize
- lua52Packages.busted
- lua52Packages.cassowary
- lua52Packages.dkjson
- lua52Packages.inspect
- lua52Packages.ldoc
- lua52Packages.lua-resty-http
- lua52Packages.lua-resty-jwt
- lua52Packages.lua-resty-openidc
- lua52Packages.lua-resty-openssl
- lua52Packages.lua-resty-session
- lua52Packages.lua-zlib
- lua52Packages.luacheck
- lua52Packages.luaevent
- lua52Packages.lualogging
- lua52Packages.luarepl
- lua52Packages.luasec
- lua52Packages.luasocket
- lua52Packages.luasql-sqlite3
- lua52Packages.penlight
- lua52Packages.plenary-nvim
- lua52Packages.rapidjson
- lua52Packages.std-_debug
- lua52Packages.std-normalize
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.digestif
- lua53Packages.dkjson
- lua53Packages.inspect
- lua53Packages.ldoc
- lua53Packages.lua-resty-http
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-resty-session
- lua53Packages.lua-zlib
- lua53Packages.luacheck
- lua53Packages.luaevent
- lua53Packages.lualogging
- lua53Packages.luarepl
- lua53Packages.luasec
- lua53Packages.luasocket
- lua53Packages.luasql-sqlite3
- lua53Packages.penlight
- lua53Packages.plenary-nvim
- lua53Packages.rapidjson
- lua53Packages.std-_debug
- lua53Packages.std-normalize
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.dkjson
- luajitPackages.gitsigns-nvim
- luajitPackages.inspect
- luajitPackages.ldoc
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session
- luajitPackages.lua-zlib
- luajitPackages.luacheck
- luajitPackages.luaevent
- luajitPackages.lualogging
- luajitPackages.luarepl
- luajitPackages.luasec
- luajitPackages.luasocket
- luajitPackages.luasql-sqlite3
- luajitPackages.penlight
- luajitPackages.plenary-nvim
- luajitPackages.rapidjson
- luajitPackages.std-_debug
- luajitPackages.std-normalize
- minitube
- mnemosyne
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- mudlet
- openrussian-cli
- plex-media-player
- plex-mpv-shim
- prosody
- python310Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- stremio
- sublime-music
- ytfzf

But only 14 of these build failures are actual failures, the rest just fails
for a failing dependency (klick to show)
error: builder for '/nix/store/dl1s9b4yx1l5brh6c77hgcigh1al9nf3-lua5.1-readline-3.1-0.drv' failed with exit code 1;

       last 10 log lines:
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz or
       >         /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.zip, and cannot find /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.ZIP, period.
       > tar: Old option 'f' requires an argument.
       > Try 'tar --help' or 'tar --usage' for more information.
       > source root is ./readline-3.0
       > chmod: cannot access './readline-3.0': No such file or directory
       For full logs, run 'nix log /nix/store/dl1s9b4yx1l5brh6c77hgcigh1al9nf3-lua5.1-readline-3.1-0.drv'.

error: builder for '/nix/store/2rfd7ygkyrv0g8yxzrkpbhmrdzr1vacg-lua5.1-lua-lsp-0.1.0-2.drv' failed with exit code 1;

       last 10 log lines:
       >    dkjson ~> 2.5 (not installed)
       >
       > lua-lsp 0.1.0-2 depends on lua >= 5.1, < 5.4 (5.1-1 provided by VM)
       > lua-lsp 0.1.0-2 depends on dkjson ~> 2.5 (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading http://luarocks.logiceditor.com/rocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       >
       > Error: Could not satisfy dependency dkjson ~> 2.5: No results matching query were found for Lua 5.1.
       For full logs, run 'nix log /nix/store/2rfd7ygkyrv0g8yxzrkpbhmrdzr1vacg-lua5.1-lua-lsp-0.1.0-2.drv'.

error: builder for '/nix/store/pb8hzilylmfys0xfh6xc0ni1xmn96yzp-lua5.2-lua-lsp-0.1.0-2.drv' failed with exit code 1;

       last 10 log lines:
       >    dkjson ~> 2.5 (not installed)
       >
       > lua-lsp 0.1.0-2 depends on lua >= 5.1, < 5.4 (5.2-1 provided by VM)
       > lua-lsp 0.1.0-2 depends on dkjson ~> 2.5 (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.2 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.2 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.2 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading http://luarocks.logiceditor.com/rocks/manifest-5.2 - no downloader tool available, please install wget or curl in your system
       >
       > Error: Could not satisfy dependency dkjson ~> 2.5: No results matching query were found for Lua 5.2.
       For full logs, run 'nix log /nix/store/pb8hzilylmfys0xfh6xc0ni1xmn96yzp-lua5.2-lua-lsp-0.1.0-2.drv'.

error: builder for '/nix/store/1hxbp8hpd087gnzl1g28q83aajblf0r3-lua5.2-readline-3.1-0.drv' failed with exit code 1;

       last 10 log lines:
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz or
       >         /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.zip, and cannot find /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.ZIP, period.
       > tar: Old option 'f' requires an argument.
       > Try 'tar --help' or 'tar --usage' for more information.
       > source root is ./readline-3.0
       > chmod: cannot access './readline-3.0': No such file or directory
       For full logs, run 'nix log /nix/store/1hxbp8hpd087gnzl1g28q83aajblf0r3-lua5.2-readline-3.1-0.drv'.

error: builder for '/nix/store/2na0ghjh8ki0wlsb1j21sm4dcsbifkhf-lua5.3-lua-lsp-0.1.0-2.drv' failed with exit code 1;

       last 10 log lines:
       >    dkjson ~> 2.5 (not installed)
       >
       > lua-lsp 0.1.0-2 depends on lua >= 5.1, < 5.4 (5.3-1 provided by VM)
       > lua-lsp 0.1.0-2 depends on dkjson ~> 2.5 (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.3 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.3 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.3 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading http://luarocks.logiceditor.com/rocks/manifest-5.3 - no downloader tool available, please install wget or curl in your system
       >
       > Error: Could not satisfy dependency dkjson ~> 2.5: No results matching query were found for Lua 5.3.
       For full logs, run 'nix log /nix/store/2na0ghjh8ki0wlsb1j21sm4dcsbifkhf-lua5.3-lua-lsp-0.1.0-2.drv'.

error: builder for '/nix/store/51ingdg1hnsafqfb4ny97v0h35ry2sml-lua5.3-readline-3.1-0.drv' failed with exit code 1;

       last 10 log lines:
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz or
       >         /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.zip, and cannot find /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.ZIP, period.
       > tar: Old option 'f' requires an argument.
       > Try 'tar --help' or 'tar --usage' for more information.
       > source root is ./readline-3.0
       > chmod: cannot access './readline-3.0': No such file or directory
       For full logs, run 'nix log /nix/store/51ingdg1hnsafqfb4ny97v0h35ry2sml-lua5.3-readline-3.1-0.drv'.

error: builder for '/nix/store/861zjsszs8hf87lzhrgf6s2q5a9f7dxx-luajit-2.1.0-2022-04-05-lua-lsp-0.1.0-2.drv' failed with exit code 1;

       last 10 log lines:
       >    dkjson ~> 2.5 (not installed)
       >
       > lua-lsp 0.1.0-2 depends on lua >= 5.1, < 5.4 (5.1-1 provided by VM)
       > lua-lsp 0.1.0-2 depends on dkjson ~> 2.5 (not installed)
       > Warning: Failed searching manifest: Failed downloading https://luarocks.org/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading https://luafr.org/luarocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       > Warning: Failed searching manifest: Failed downloading http://luarocks.logiceditor.com/rocks/manifest-5.1 - no downloader tool available, please install wget or curl in your system
       >
       > Error: Could not satisfy dependency dkjson ~> 2.5: No results matching query were found for Lua 5.1.
       For full logs, run 'nix log /nix/store/861zjsszs8hf87lzhrgf6s2q5a9f7dxx-luajit-2.1.0-2022-04-05-lua-lsp-0.1.0-2.drv'.

error: builder for '/nix/store/9mda41rh3z0hswcqa4xh4b7v940r1h42-lua5.3-luv-1.43.0-0.drv' failed with exit code 1;

       last 10 log lines:
       > post-installation fixup
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gqnklq7s96gv00mxyd5v97lkcp7zzdaf-lua5.3-luv-1.43.0-0
       > shrinking /nix/store/gqnklq7s96gv00mxyd5v97lkcp7zzdaf-lua5.3-luv-1.43.0-0/lib/lua/5.3/luv.so
       > strip is /nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/gqnklq7s96gv00mxyd5v97lkcp7zzdaf-lua5.3-luv-1.43.0-0/lib
       > patching script interpreter paths in /nix/store/gqnklq7s96gv00mxyd5v97lkcp7zzdaf-lua5.3-luv-1.43.0-0
       > checking for references to /build/ in /nix/store/gqnklq7s96gv00mxyd5v97lkcp7zzdaf-lua5.3-luv-1.43.0-0...
       > running install tests
       > rm: cannot remove 'tests/test-dns.lua': No such file or directory
       > rm: cannot remove 'tests/test-thread.lua': No such file or directory
       For full logs, run 'nix log /nix/store/9mda41rh3z0hswcqa4xh4b7v940r1h42-lua5.3-luv-1.43.0-0.drv'.

error: builder for '/nix/store/prz1djl1pkqqsvhs1fkg06zszi7jwgya-lua5.1-luv-1.43.0-0.drv' failed with exit code 1;

       last 10 log lines:
       > post-installation fixup
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gg7qs7k9xcww6g7ddjq2xrf4lxsy7dcy-lua5.1-luv-1.43.0-0
       > shrinking /nix/store/gg7qs7k9xcww6g7ddjq2xrf4lxsy7dcy-lua5.1-luv-1.43.0-0/lib/lua/5.1/luv.so
       > strip is /nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/gg7qs7k9xcww6g7ddjq2xrf4lxsy7dcy-lua5.1-luv-1.43.0-0/lib
       > patching script interpreter paths in /nix/store/gg7qs7k9xcww6g7ddjq2xrf4lxsy7dcy-lua5.1-luv-1.43.0-0
       > checking for references to /build/ in /nix/store/gg7qs7k9xcww6g7ddjq2xrf4lxsy7dcy-lua5.1-luv-1.43.0-0...
       > running install tests
       > rm: cannot remove 'tests/test-dns.lua': No such file or directory
       > rm: cannot remove 'tests/test-thread.lua': No such file or directory
       For full logs, run 'nix log /nix/store/prz1djl1pkqqsvhs1fkg06zszi7jwgya-lua5.1-luv-1.43.0-0.drv'.

error: builder for '/nix/store/rw9s09civyd2zy3p393w90pfk073vq1r-lua5.2-luv-1.43.0-0.drv' failed with exit code 1;

       last 10 log lines:
       > post-installation fixup
       > shrinking RPATHs of ELF executables and libraries in /nix/store/kac4jvq3ykybgr06kwp97lrqa04jwnw2-lua5.2-luv-1.43.0-0
       > shrinking /nix/store/kac4jvq3ykybgr06kwp97lrqa04jwnw2-lua5.2-luv-1.43.0-0/lib/lua/5.2/luv.so
       > strip is /nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/kac4jvq3ykybgr06kwp97lrqa04jwnw2-lua5.2-luv-1.43.0-0/lib
       > patching script interpreter paths in /nix/store/kac4jvq3ykybgr06kwp97lrqa04jwnw2-lua5.2-luv-1.43.0-0
       > checking for references to /build/ in /nix/store/kac4jvq3ykybgr06kwp97lrqa04jwnw2-lua5.2-luv-1.43.0-0...
       > running install tests
       > rm: cannot remove 'tests/test-dns.lua': No such file or directory
       > rm: cannot remove 'tests/test-thread.lua': No such file or directory
       For full logs, run 'nix log /nix/store/rw9s09civyd2zy3p393w90pfk073vq1r-lua5.2-luv-1.43.0-0.drv'.

error: builder for '/nix/store/qsp7n440jjf94in1s5881bd3c3wq6v2y-luajit-2.1.0-2022-04-05-readline-3.1-0.drv' failed with exit code 1;

       last 10 log lines:
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz or
       >         /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.zip, and cannot find /nix/store/ylwh5ypr1w5l6dc8hlj217nix431bsa2-readline-3.1.tar.gz.ZIP, period.
       > tar: Old option 'f' requires an argument.
       > Try 'tar --help' or 'tar --usage' for more information.
       > source root is ./readline-3.0
       > chmod: cannot access './readline-3.0': No such file or directory
       For full logs, run 'nix log /nix/store/qsp7n440jjf94in1s5881bd3c3wq6v2y-luajit-2.1.0-2022-04-05-readline-3.1-0.drv'.

error: builder for '/nix/store/p3qwh85m38i4gwwsxd621rgpkdgggv4y-luv-1.43.0-0.drv' failed with exit code 1;

       last 10 log lines:
       > -- Performing Test LJ_TARGET_MIPS - Failed
       > CMake Error at deps/luajit.cmake:141 (MESSAGE):
       >   architecture not supported
       > Call Stack (most recent call first):
       >   CMakeLists.txt:158 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/luv-1.43.0-0/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/luv-1.43.0-0/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/p3qwh85m38i4gwwsxd621rgpkdgggv4y-luv-1.43.0-0.drv'.

error: builder for '/nix/store/q9nyrksi1xs4h5ynz5wizs9kl34fqvc3-luajit-2.1.0-2022-04-05-luv-1.43.0-0.drv' failed with exit code 1;

       last 10 log lines:
       > post-installation fixup
       > shrinking RPATHs of ELF executables and libraries in /nix/store/mrr9cxa2xayy70gc2x4f4fa175va7k76-luajit-2.1.0-2022-04-05-luv-1.43.0-0
       > shrinking /nix/store/mrr9cxa2xayy70gc2x4f4fa175va7k76-luajit-2.1.0-2022-04-05-luv-1.43.0-0/lib/lua/5.1/luv.so
       > strip is /nix/store/k0np19xv7wjc1grhrb2y6r85qiv1cikd-gcc-wrapper-11.2.0/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/mrr9cxa2xayy70gc2x4f4fa175va7k76-luajit-2.1.0-2022-04-05-luv-1.43.0-0/lib
       > patching script interpreter paths in /nix/store/mrr9cxa2xayy70gc2x4f4fa175va7k76-luajit-2.1.0-2022-04-05-luv-1.43.0-0
       > checking for references to /build/ in /nix/store/mrr9cxa2xayy70gc2x4f4fa175va7k76-luajit-2.1.0-2022-04-05-luv-1.43.0-0...
       > running install tests
       > rm: cannot remove 'tests/test-dns.lua': No such file or directory
       > rm: cannot remove 'tests/test-thread.lua': No such file or directory
       For full logs, run 'nix log /nix/store/q9nyrksi1xs4h5ynz5wizs9kl34fqvc3-luajit-2.1.0-2022-04-05-luv-1.43.0-0.drv'.

error: builder for '/nix/store/dixbphqh7w9viyf9976rdwh5qin29g3w-maple.drv' failed with exit code 1;

       last 10 log lines:
       >
       > ERROR: cargoSha256 is out of date
       >
       > Cargo.lock is not the same in maple-vendor.tar.gz
       >
       > To fix the issue:
       > 1. Use "0000000000000000000000000000000000000000000000000000" as the cargoSha256 value
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the 'got: sha256:' value back into the cargoSha256 field
       >
       For full logs, run 'nix log /nix/store/dixbphqh7w9viyf9976rdwh5qin29g3w-maple.drv'.

Of these at least lua-lsp has actual problems with this update as I am updating dkjson from 2.5 to 2.6 but lua-lsp specifies it as a dependency with `~> 2.5` which means `>= 2.5 && < 2.6`.

The readline package has some trouble finding and extracting the source zip file.

The luv package has some trouble removing a test file.

(These three are repreated for different lua versions)

Finally the maple derivation is not a lua package and it reports problems with the cargo lock file and some sha, so I suspect this  has nothing to do with this update. It is not a top level derivation in nixpkgs but a local derivation inside vim-clap.i
(`nix build nixpkgs\#vimPlugins.vim-clap` reports the same build problem for maple so that is not due to this update)
