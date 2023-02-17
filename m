From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] node2nix: pull in patch to fix bin scripts with crlf line-endings
Date: Fri, 17 Feb 2023 00:30:20 +0000
Message-ID: <216728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216728
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Pull in fix from svanderburg/node2nix#314

This is minor fallout from #193337 which made node2nix handle installing script bins itself (since npm stopped doing that correctly)

It seems npm was doing line-ending normalization when installing these files itself, so in addition to making all bins executable we now also do a crlf to lf conversionon on them if they are a script with a shebang

This is rather hacky, but hopefully we'll be able to support most Node.js packages with more modern tooling soon and can use node2nix less in the future

Fixes #216306

cc: @winterqt

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### nixpkgs-review

Result of `nixpkgs-review pr 216728` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- breitbandmessung
- odoo
- oni2
- teleprompter
- vimPlugins.coc-imselect
- whalebird
- zerobin

  1 package blacklisted:

- tests.writers

  5 packages failed to build: (*note*: failures exist on `master` too)

- openmoji-black
- openmoji-color
- sage
- sageWithDoc
- spacegun

  207 packages built:

- airfield
- akkoma-frontends.akkoma-fe
- antennas
- antora
- balanceofsatoshis
- base16-builder
- bat-extras.prettybat
- bibtex-tidy
- bitwarden-cli
- castnow
- cinnamon.xreader
- code-server
- commitlint
- concurrently
- create-cycle-app
- discourse
- discourseAllPlugins
- electron-fiddle
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-coverage
- elmPackages.elm-doc-preview
- elmPackages.elm-git-install
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-pages
- elmPackages.elm-review
- elmPackages.elm-test
- elmPackages.elm-upgrade
- elmPackages.elm-verify-examples
- elmPackages.elm-xref
- emanote
- emojione
- epgstation
- ethercalc
- fast-cli
- flexoptix-app
- flood
- gnomeExtensions.pop-shell
- google-clasp
- grafana-image-renderer
- gtop
- haskellPackages.aeson-typescript
- haskellPackages.emanote
- haskellPackages.servant-typescript
- haskellPackages.tailwind
- hueadm
- image_optim
- imapnotify
- imgbrd-grabber
- joplin
- lessc
- lighthouse
- mastodon-bot
- mongosh
- morgen
- mx-puppet-discord
- n8n
- node2nix
- onlykey
- pm2
- postcss-cli
- pscid
- psitransfer
- pulp
- purescript-psa
- pyright
- python310Packages.batchspawner
- python310Packages.dockerspawner
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.oauthenticator
- python311Packages.batchspawner
- python311Packages.dockerspawner
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.oauthenticator
- quarto
- redoc-cli
- reveal-md
- shepherd
- shout
- slack
- sloc
- styx
- tandoor-recipes
- teams
- teck-programmer
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.plugins.shortcuts
- theLoungePlugins.themes.abyss
- theLoungePlugins.themes.amoled
- theLoungePlugins.themes.amoled-sourcecodepro
- theLoungePlugins.themes.bdefault
- theLoungePlugins.themes.bmorning
- theLoungePlugins.themes.chord
- theLoungePlugins.themes.classic
- theLoungePlugins.themes.common
- theLoungePlugins.themes.crypto
- theLoungePlugins.themes.discordapp
- theLoungePlugins.themes.dracula
- theLoungePlugins.themes.dracula-official
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- theLoungePlugins.themes.gruvbox
- theLoungePlugins.themes.hexified
- theLoungePlugins.themes.ion
- theLoungePlugins.themes.light
- theLoungePlugins.themes.midnight
- theLoungePlugins.themes.mininapse
- theLoungePlugins.themes.monokai-console
- theLoungePlugins.themes.mortified
- theLoungePlugins.themes.neuron-fork
- theLoungePlugins.themes.new-morning
- theLoungePlugins.themes.new-morning-compact
- theLoungePlugins.themes.nologo
- theLoungePlugins.themes.nord
- theLoungePlugins.themes.onedark
- theLoungePlugins.themes.purplenight
- theLoungePlugins.themes.scoutlink
- theLoungePlugins.themes.seraphimrp
- theLoungePlugins.themes.solarized
- theLoungePlugins.themes.solarized-fork-monospace
- theLoungePlugins.themes.zenburn
- theLoungePlugins.themes.zenburn-monospace
- theLoungePlugins.themes.zenburn-sourcecodepro
- thelounge
- triton
- typescript
- uppy-companion
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-docker
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-ltex
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-nginx
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-sh
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-sqlfluff
- vimPlugins.coc-stylelint
- vimPlugins.coc-sumneko-lua
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-toml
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
- vimPlugins.markdown-preview-nvim
- vscode
- vscode-extensions.matklad.rust-analyzer (vscode-extensions.rust-lang.rust-analyzer)
- vscode-extensions.ms-python.vscode-pylance
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- weylus
- whitebophir
- wrangler
- wring
- yaml-language-server
- ycmd
- zx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216728
base-commit: c707238dc262923da5a53a5a11914117caac07a2
