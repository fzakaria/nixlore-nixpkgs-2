From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] add overrides for remaining packages
Date: Sat, 19 Feb 2022 23:46:56 +0000
Message-ID: <160978.patch.0020f076a844@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/0020f076a844c10288938db703ccbbc2fda84692
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |   1 +
 .../vscode/extensions/extension-names.txt     | 259 ++++----
 .../editors/vscode/extensions/generated.nix   | 565 +++++++++++++-----
 .../editors/vscode/extensions/overrides.nix   | 143 ++++-
 4 files changed, 707 insertions(+), 261 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4a5a72b496af..033a1ad63200 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -41,6 +41,7 @@ let
     jpoissonnier.vscode-styled-components = super.jpoissonnier.vscode-styled-components;
     elixir-lsp.vscode-elixir-ls = super.JakeBecker.elixir-ls;
     jakebecker.elixir-ls = super.JakeBecker.elixir-ls;
+    matklad.rust-analyzer = super.rust-lang.rust-analyzer;
   };
 
   # overlays will be applied left to right, overrides should come after aliases.
diff --git a/pkgs/applications/editors/vscode/extensions/extension-names.txt b/pkgs/applications/editors/vscode/extensions/extension-names.txt
index f030e2bb0bd3..c3648f6083c7 100644
--- a/pkgs/applications/editors/vscode/extensions/extension-names.txt
+++ b/pkgs/applications/editors/vscode/extensions/extension-names.txt
@@ -1,105 +1,104 @@
-#1Password.op-vscode
-#4ops.terraform
-#a5huynh.vscode-ron
-#alanz.vscode-hie-server
-#adpyke.codesnap
-#alefragnani.bookmarks
-#alefragnani.project-manager
-#alexdima.copy-relative-path
-#alygin.vscode-tlaplus
-#angular.ng-template
-#antfu.icons-carbon
-#antfu.slidev
-#antyos.openscad
-#apollographql.vscode-apollo
-#arcticicestudio.nord-visual-studio-code
-#arjun.swagger-viewer
-#arrterian.nix-env-selector
-#asciidoctor.asciidoctor-vscode
-#asvetliakov.vscode-neovim
+1Password.op-vscode
+4ops.terraform
+a5huynh.vscode-ron
+alanz.vscode-hie-server
+adpyke.codesnap
+alefragnani.bookmarks
+alefragnani.project-manager
+alexdima.copy-relative-path
+alygin.vscode-tlaplus
+angular.ng-template
+antfu.icons-carbon
+antfu.slidev
+antyos.openscad
+apollographql.vscode-apollo
+arcticicestudio.nord-visual-studio-code
+arjun.swagger-viewer
+arrterian.nix-env-selector
+asciidoctor.asciidoctor-vscode
+asvetliakov.vscode-neovim
 attilabuti.brainfuck-syntax
-#ms-python.vscode-pylance
-#b4dm4n.nixpkgs-fmt
-#baccata.scaladex-search
-#badochov.ocaml-formatter
-#bbenoist.nix
-#benfradet.vscode-unison
-#betterthantomorrow.calva
-#bodil.file-browser
-#bierner.emojisense
-#bierner.markdown-checkbox
-#bierner.markdown-emoji
-#bierner.markdown-mermaid
-#bradlc.vscode-tailwindcss
-#brettm12345.nixfmt-vscode
-#bungcip.better-toml
-#chenglou92.rescript-vscode
-#christian-kohler.path-intellisense
-#cmschuetz12.wal
-#codezombiech.gitignore
-#coenraads.bracket-pair-colorizer
-#coenraads.bracket-pair-colorizer-2
-#coolbear.systemd-unit-file
-#cweijan.vscode-database-client2
-#dbaeumer.vscode-eslint
-#daohong-emilio.yash
-#davidanson.vscode-markdownlint
-#davidlday.languagetool-linter
-#denoland.vscode-deno
-#dhall.dhall-lang
-#dhall.vscode-dhall-lsp-server
-#disneystreaming.smithy
-#divyanshuagrawal.competitive-programming-helper
-#donjayamanne.githistory
-#dotjoshjohnson.xml
-#dracula-theme.theme-dracula
-#eamodio.gitlens
-#editorconfig.editorconfig
-#edonet.vscode-command-runner
-#eg2.vscode-npm-script
-#elmtooling.elm-ls-vscode
-#emmanuelbeziat.vscode-great-icons
-#esbenp.prettier-vscode
+ms-python.vscode-pylance
+b4dm4n.nixpkgs-fmt
+baccata.scaladex-search
+badochov.ocaml-formatter
+bbenoist.nix
+benfradet.vscode-unison
+betterthantomorrow.calva
+bodil.file-browser
+bierner.emojisense
+bierner.markdown-checkbox
+bierner.markdown-emoji
+bierner.markdown-mermaid
+bradlc.vscode-tailwindcss
+brettm12345.nixfmt-vscode
+bungcip.better-toml
+chenglou92.rescript-vscode
+christian-kohler.path-intellisense
+cmschuetz12.wal
+codezombiech.gitignore
+coenraads.bracket-pair-colorizer
+coenraads.bracket-pair-colorizer-2
+coolbear.systemd-unit-file
+cweijan.vscode-database-client2
+dbaeumer.vscode-eslint
+daohong-emilio.yash
+davidanson.vscode-markdownlint
+davidlday.languagetool-linter
+denoland.vscode-deno
+dhall.dhall-lang
+dhall.vscode-dhall-lsp-server
+disneystreaming.smithy
+divyanshuagrawal.competitive-programming-helper
+donjayamanne.githistory
+dotjoshjohnson.xml
+dracula-theme.theme-dracula
+eamodio.gitlens
+editorconfig.editorconfig
+edonet.vscode-command-runner
+eg2.vscode-npm-script
+elmtooling.elm-ls-vscode
+emmanuelbeziat.vscode-great-icons
+esbenp.prettier-vscode
 #ethansk.restore-terminals - todo: no license https://github.com/EthanSK/restore-terminals-vscode/issues/24
-#evzen-wybitul.magic-racket
-#faustinoaq.lex-flex-yacc-bison
-#file-icons.file-icons
-#foam.foam-vscode
-#formulahendry.auto-close-tag
-#formulahendry.auto-rename-tag
-#formulahendry.code-runner
-#foxundermoon.shell-format
-#freebroccolo.reasonml
-#gencer.html-slim-scss-css-class-completion
-#gitlab.gitlab-workflow
-#grapecity.gc-excelviewer
-#humao.rest-client
-#jkillian.custom-local-formatters
-#kamikillerto.vscode-colorize
-#github.copilot
-#github.github-vscode-theme
-#github.vscode-pull-request-github
-#golang.go
-#graphql.vscode-graphql
-#gruntfuggly.todo-tree
-#haskell.haskell
-#hashicorp.terraform
-#hookyqr.beautify
-#ibm.output-colorizer
-#iciclesoft.workspacesort
-#ionide.ionide-fsharp
-#JakeBecker.elixir-ls
-#influxdata.flux
-#irongeek.vscode-env
-#jakebecker.elixir-ls
-#james-yu.latex-workshop
-#jdinhlife.gruvbox
-#jnoortheen.nix-ide
-#jock.svg
-#johnpapa.vscode-peacock
-#styled-components.vscode-styled-components
-#justusadam.language-haskell
-
+evzen-wybitul.magic-racket
+faustinoaq.lex-flex-yacc-bison
+file-icons.file-icons
+foam.foam-vscode
+formulahendry.auto-close-tag
+formulahendry.auto-rename-tag
+formulahendry.code-runner
+foxundermoon.shell-format
+freebroccolo.reasonml
+gencer.html-slim-scss-css-class-completion
+gitlab.gitlab-workflow
+grapecity.gc-excelviewer
+humao.rest-client
+jkillian.custom-local-formatters
+kamikillerto.vscode-colorize
+github.copilot
+github.github-vscode-theme
+github.vscode-pull-request-github
+golang.go
+graphql.vscode-graphql
+gruntfuggly.todo-tree
+haskell.haskell
+hashicorp.terraform
+hookyqr.beautify
+ibm.output-colorizer
+iciclesoft.workspacesort
+ionide.ionide-fsharp
+JakeBecker.elixir-ls
+influxdata.flux
+irongeek.vscode-env
+jakebecker.elixir-ls
+james-yu.latex-workshop
+jdinhlife.gruvbox
+jnoortheen.nix-ide
+jock.svg
+johnpapa.vscode-peacock
+styled-components.vscode-styled-components
+justusadam.language-haskell
 kahole.magit
 kamadorueda.alejandra
 kddejong.vscode-cfn-lint
@@ -129,3 +128,63 @@ ms-vscode.anycode
 mvllow.rose-pine
 njpwerner.autodocstring
 octref.vetur
+oderwat.indent-rainbow
+phoenixframework.phoenix
+redhat.java
+redhat.vscode-yaml
+rioj7.commandOnAllFiles
+rubymaniac.vscode-paste-and-indent
+rust-lang.rust-analyzer
+ocamllabs.ocaml-platform
+pkief.material-icon-theme
+pkief.material-product-icons
+prisma.prisma
+richie5um2.snake-trail
+ritwickdey.liveserver
+roman.ayu-next
+rubbersheep.gi
+ryu1kn.partial-diff
+scala-lang.scala
+scalameta.metals
+serayuzgur.crates
+shardulm94.trailing-spaces
+shyykoserhiy.vscode-spotify
+silvenon.mdx
+skellock.just
+skyapps.fish-vscode
+slevesque.vscode-multiclip
+spywhere.guides
+stefanjarina.vscode-eex-snippets
+stephlin.vscode-tmux-keybinding
+stkb.rewrap
+streetsidesoftware.code-spell-checker
+svelte.svelte-vscode
+svsool.markdown-memo
+tabnine.tabnine-vscode
+takayama.vscode-qq
+tamasfe.even-better-toml
+theangryepicbanana.language-pascal
+tiehuis.zig
+timonwong.shellcheck
+tobiasalthoff.atom-material-theme
+tomoki1207.pdf
+tuttieee.emacs-mcx
+tyriar.sort-lines
+usernamehw.errorlens
+vadimcn.vscode-lldb
+valentjn.vscode-ltex
+viktorqvarfordt.vscode-pitch-black-theme
+vincaslt.highlight-matching-tag
+ms-vsliveshare.vsliveshare
+vscodevim.vim
+vspacecode.vspacecode
+vspacecode.whichkey
+wix.vscode-import-cost
+xadillax.viml
+xaver.clang-format
+xyz.local-history
+yzhang.markdown-all-in-one
+zhuangtongfa.material-theme
+WakaTime.vscode-wakatime
+wholroyd.jinja
+zxh404.vscode-proto3
diff --git a/pkgs/applications/editors/vscode/extensions/generated.nix b/pkgs/applications/editors/vscode/extensions/generated.nix
index 09fa6f3a8bc5..5929428abf0a 100644
--- a/pkgs/applications/editors/vscode/extensions/generated.nix
+++ b/pkgs/applications/editors/vscode/extensions/generated.nix
@@ -9,253 +9,524 @@
     };
     meta.license = [ lib.licenses.mit ];
   };
-  kahole.magit = buildVscodeMarketplaceExtension {
+  oderwat.indent-rainbow = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "kahole";
-      name = "magit";
-      version = "0.6.29";
-      sha256 = "04nf98c1z384zsxkydxv6lvcwzymp7g0x69h8csmpaa3pfydw208";
+      publisher = "oderwat";
+      name = "indent-rainbow";
+      version = "8.3.1";
+      sha256 = "0iwd6y2x2nx52hd3bsav3rrhr7dnl4n79ln09picmnh1mp4rrs3l";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  kamadorueda.alejandra = buildVscodeMarketplaceExtension {
+  phoenixframework.phoenix = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "kamadorueda";
-      name = "alejandra";
-      version = "1.0.0";
-      sha256 = "1ncjzhrc27c3cwl2cblfjvfg23hdajasx8zkbnwx5wk6m2649s88";
+      publisher = "phoenixframework";
+      name = "phoenix";
+      version = "0.1.1";
+      sha256 = "0pd1s6f1lm96y1q9d9aj7sa8n0vc0cjrggiyyh1azwa5h59v1w01";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  redhat.java = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "redhat";
+      name = "java";
+      version = "1.9.2022070104";
+      sha256 = "182dr8rziddkmmiv5jvgr7ybilrh83wrfqj8ykwzgsybymks1a2b";
+    };
+    meta.license = [ lib.licenses.epl20 ];
+  };
+  redhat.vscode-yaml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "redhat";
+      name = "vscode-yaml";
+      version = "1.8.0";
+      sha256 = "1djd4mxnfrrlgiyrqjrrchza3q229sy57d71dggvf6f5k2wnj1qv";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  rioj7.commandOnAllFiles = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "rioj7";
+      name = "commandOnAllFiles";
+      version = "0.3.0";
+      sha256 = "04f1sb5rxjwkmidpymhqanv8wvp04pnw66098836dns906p4gldl";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  rubymaniac.vscode-paste-and-indent = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "rubymaniac";
+      name = "vscode-paste-and-indent";
+      version = "0.0.8";
+      sha256 = "0fqwcvwq37ndms6vky8jjv0zliy6fpfkh8d9raq8hkinfxq6klgl";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  rust-lang.rust-analyzer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "rust-lang";
+      name = "rust-analyzer";
+      version = "0.4.1113";
+      sha256 = "0gsr58iy6m4gl6xz8s7nyj0jbmprv8hzw1xda2nal4yanh75395v";
+    };
+    meta.license = [ lib.licenses.mit lib.licenses.asl20 ];
+  };
+  ocamllabs.ocaml-platform = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ocamllabs";
+      name = "ocaml-platform";
+      version = "1.10.7";
+      sha256 = "1vbazbgdk5g3sa72wk0vd4i354bw3kagdmp0bzr56v4jwspnw587";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  pkief.material-icon-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "pkief";
+      name = "material-icon-theme";
+      version = "4.19.0";
+      sha256 = "1azkkp4bnd7n8v0m4325hfrr6p6ikid88xbxaanypji25pnyq5a4";
+    };
+  };
+  pkief.material-product-icons = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "pkief";
+      name = "material-product-icons";
+      version = "1.3.0";
+      sha256 = "1my2rvyvvrn61jl1g2hnjgpsma1c7czr6ip4y1006d9ghqsc9h3k";
     };
-    meta.license = [ lib.licenses.unlicense ];
   };
-  kddejong.vscode-cfn-lint = buildVscodeMarketplaceExtension {
+  prisma.prisma = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "kddejong";
-      name = "vscode-cfn-lint";
-      version = "0.21.0";
-      sha256 = "1x7w97a34mbjx5pndlil7dhicjv2w0n58b60g5ibpvxlvy49grr2";
+      publisher = "prisma";
+      name = "prisma";
+      version = "4.0.0";
+      sha256 = "14w7ikqannkxg3ck690ix8pdzrbggiq75vgy8ag97dqkvm0lvg8l";
     };
     meta.license = [ lib.licenses.asl20 ];
   };
-  kubukoz.nickel-syntax = buildVscodeMarketplaceExtension {
+  richie5um2.snake-trail = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "kubukoz";
-      name = "nickel-syntax";
-      version = "0.0.1";
-      sha256 = "010zn58j9kdb2jpxmlfyyyais51pwn7v2c5cfi4051ayd02b9n3s";
+      publisher = "richie5um2";
+      name = "snake-trail";
+      version = "0.6.0";
+      sha256 = "0wkpq9f48hplrgabb0v1ij6fc4sb8h4a93dagw4biprhnnm3qx49";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ritwickdey.liveserver = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ritwickdey";
+      name = "liveserver";
+      version = "5.7.5";
+      sha256 = "0afjp8jr1s0f3ag0q8kw5d8cyd5fh6vzkfx2wdqq4pihm7ivp9xc";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  roman.ayu-next = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "roman";
+      name = "ayu-next";
+      version = "1.2.9";
+      sha256 = "10kb9i86f6pl6q9aqjzdqf1kiwpagd6rskxg6spcm66iy6m6f1mg";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  llvm-vs-code-extensions.vscode-clangd = buildVscodeMarketplaceExtension {
+  rubbersheep.gi = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "llvm-vs-code-extensions";
-      name = "vscode-clangd";
-      version = "0.1.17";
-      sha256 = "1vgk4xsdbx0v6sy09wkb63qz6i64n6qcmpiy49qgh2xybskrrzvf";
+      publisher = "rubbersheep";
+      name = "gi";
+      version = "0.2.11";
+      sha256 = "0j9k6wm959sziky7fh55awspzidxrrxsdbpz1d79s5lr5r19rs6j";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  lokalise.i18n-ally = buildVscodeMarketplaceExtension {
+  ryu1kn.partial-diff = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ryu1kn";
+      name = "partial-diff";
+      version = "1.4.3";
+      sha256 = "0x3lkvna4dagr7s99yykji3x517cxk5kp7ydmqa6jb4bzzsv1s6h";
+    };
+  };
+  scala-lang.scala = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "scala-lang";
+      name = "scala";
+      version = "0.5.5";
+      sha256 = "1gqgamm97sq09za8iyb06jf7hpqa2mlkycbx6zpqwvlwd3a92qr1";
+    };
+  };
+  scalameta.metals = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "lokalise";
-      name = "i18n-ally";
-      version = "2.8.1";
-      sha256 = "0m2r3rflb6yx1y8gh9r8b7j8ia6iswhq2q4kxn7z6v8f6y5bndd0";
+      publisher = "scalameta";
+      name = "metals";
+      version = "1.17.10";
+      sha256 = "0vi51l1g26y027g0ag989ygb4rcn11kmxmgb2b9kwbc328s31n3x";
     };
+    meta.license = [ lib.licenses.asl20 ];
   };
-  mads-hartmann.bash-ide-vscode = buildVscodeMarketplaceExtension {
+  serayuzgur.crates = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mads-hartmann";
-      name = "bash-ide-vscode";
-      version = "1.14.0";
-      sha256 = "058z0fil0xpbnay6b5hgd31bgd3k4x3rnfyb8n0a0m198sxrpd5z";
+      publisher = "serayuzgur";
+      name = "crates";
+      version = "0.5.10";
+      sha256 = "1dbhd6xbawbnf9p090lpmn8i5gg1f7y8xk2whc9zhg4432kdv3vd";
+    };
+  };
+  shardulm94.trailing-spaces = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "shardulm94";
+      name = "trailing-spaces";
+      version = "0.3.1";
+      sha256 = "0h30zmg5rq7cv7kjdr5yzqkkc1bs20d72yz9rjqag32gwf46s8b8";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  mattn.lisp = buildVscodeMarketplaceExtension {
+  shyykoserhiy.vscode-spotify = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mattn";
-      name = "lisp";
-      version = "0.1.12";
-      sha256 = "0k10d77ffl6ybmk7mrpmlsawzwppp87aix2a2i24jq7lqnnqb9n7";
+      publisher = "shyykoserhiy";
+      name = "vscode-spotify";
+      version = "3.2.1";
+      sha256 = "14d68rcnjx4a20r0ps9g2aycv5myyhks5lpfz0syr2rxr4kd1vh6";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  mhutchie.git-graph = buildVscodeMarketplaceExtension {
+  silvenon.mdx = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mhutchie";
-      name = "git-graph";
-      version = "1.30.0";
-      sha256 = "000zhgzijf3h6abhv4p3cz99ykj6489wfn81j0s691prr8q9lxxh";
+      publisher = "silvenon";
+      name = "mdx";
+      version = "0.1.0";
+      sha256 = "1mzsqgv0zdlj886kh1yx1zr966yc8hqwmiqrb1532xbmgyy6adz3";
     };
   };
-  marp-team.marp-vscode = buildVscodeMarketplaceExtension {
+  skellock.just = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "marp-team";
-      name = "marp-vscode";
-      version = "2.1.0";
-      sha256 = "0x0wssq2nmllxkw8zlbf2mfbhd5gpp7pwxw920kz2ai7x0kk8k3s";
+      publisher = "skellock";
+      name = "just";
+      version = "2.0.0";
+      sha256 = "1ph869zl757a11f8iq643f79h8gry7650a9i03mlxyxlqmspzshl";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  mikestead.dotenv = buildVscodeMarketplaceExtension {
+  skyapps.fish-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "skyapps";
+      name = "fish-vscode";
+      version = "0.2.1";
+      sha256 = "0y1ivymn81ranmir25zk83kdjpjwcqpnc9r3jwfykjd9x0jib2hl";
+    };
+  };
+  slevesque.vscode-multiclip = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "slevesque";
+      name = "vscode-multiclip";
+      version = "0.1.5";
+      sha256 = "1cg8dqj7f10fj9i0g6mi3jbyk61rs6rvg9aq28575rr52yfjc9f9";
+    };
+  };
+  spywhere.guides = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mikestead";
-      name = "dotenv";
-      version = "1.0.1";
-      sha256 = "0rs57csczwx6wrs99c442qpf6vllv2fby37f3a9rhwc8sg6849vn";
+      publisher = "spywhere";
+      name = "guides";
+      version = "0.9.3";
+      sha256 = "1kvsj085w1xax6fg0kvsj1cizqh86i0pkzpwi0sbfvmcq21i6ghn";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  mishkinf.goto-next-previous-member = buildVscodeMarketplaceExtension {
+  stefanjarina.vscode-eex-snippets = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mishkinf";
-      name = "goto-next-previous-member";
-      version = "0.0.6";
-      sha256 = "07rpnbkb51835gflf4fpr0v7fhj8hgbhsgcz2wpag8wdzdxc3025";
+      publisher = "stefanjarina";
+      name = "vscode-eex-snippets";
+      version = "0.0.8";
+      sha256 = "0j8pmrs1lk138vhqx594pzxvrma4yl3jh7ihqm2kgh0cwnkbj36m";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
+  stephlin.vscode-tmux-keybinding = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mskelton";
-      name = "one-dark-theme";
-      version = "1.14.2";
-      sha256 = "1bsk9qxvln17imy9g1j3cfghcq9g762d529iskr91fysyq81ywpa";
+      publisher = "stephlin";
+      name = "vscode-tmux-keybinding";
+      version = "0.0.7";
+      sha256 = "01ma6f1sk4xmp92n3p4mqzm96arghd410r6av9a0hy7hi76b9d9j";
     };
-    meta.license = [ lib.licenses.isc ];
   };
-  mechatroner.rainbow-csv = buildVscodeMarketplaceExtension {
+  stkb.rewrap = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mechatroner";
-      name = "rainbow-csv";
-      version = "2.4.0";
-      sha256 = "0idl63rfn068zamyx5mw3524k3pb98gv32dfbrszxyrrx4kbh1fd";
+      publisher = "stkb";
+      name = "rewrap";
+      version = "17.8.0";
+      sha256 = "1y168ar01zxdd2x73ddsckbzqq0iinax2zv3d95nhwp9asjnbpgn";
+    };
+  };
+  streetsidesoftware.code-spell-checker = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "streetsidesoftware";
+      name = "code-spell-checker";
+      version = "2.2.5";
+      sha256 = "0ayhlzh3b2mcdx6mdj00y4qxvv6mirfpnp8q5zvidm6sv3vwlcj0";
+    };
+    meta.license = [ lib.licenses.gpl3Plus ];
+  };
+  svelte.svelte-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "svelte";
+      name = "svelte-vscode";
+      version = "105.18.1";
+      sha256 = "0fa9k4j73n76fx06xr6003pn7mfapvpjjqddl5pn9i02m5q975aj";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  svsool.markdown-memo = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "svsool";
+      name = "markdown-memo";
+      version = "0.3.18";
+      sha256 = "024v54qqv8kgxv2bm8wfi64aci5xm4cry2b0z8xr322mgma2m5na";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  tabnine.tabnine-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tabnine";
+      name = "tabnine-vscode";
+      version = "3.5.60";
+      sha256 = "082dv68axp5pspf539jjvxfy16fk1smwjlai1w7kfk36yhhs97s8";
+    };
+  };
+  takayama.vscode-qq = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "takayama";
+      name = "vscode-qq";
+      version = "1.4.2";
+      sha256 = "1n6hxf604nws5569zw3m8hjbnsgblqy0v4b022ygh8q5flas51wj";
+    };
+    meta.license = [ lib.licenses.mpl20 ];
+  };
+  tamasfe.even-better-toml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tamasfe";
+      name = "even-better-toml";
+      version = "0.16.4";
+      sha256 = "0pxrky5v9d9zxbfya7cyv8m2y260x9dmlinm4ybpxnw9j9v5xvfh";
+    };
+  };
+  theangryepicbanana.language-pascal = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "theangryepicbanana";
+      name = "language-pascal";
+      version = "0.1.6";
+      sha256 = "096wwmwpas21f03pbbz40rvc792xzpl5qqddzbry41glxpzywy6b";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  tiehuis.zig = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tiehuis";
+      name = "zig";
+      version = "0.2.5";
+      sha256 = "1vmng7h7fwwgak32djlkxxdr5br0dx9w97bvgr9whxdd8fkrxi1z";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  timonwong.shellcheck = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "timonwong";
+      name = "shellcheck";
+      version = "0.19.5";
+      sha256 = "1v6z0qzcqhb458pf6dwx35xk2iw3j3swx8dhys4qpzi3cpqvd6p1";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
+  tobiasalthoff.atom-material-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tobiasalthoff";
+      name = "atom-material-theme";
+      version = "1.10.8";
+      sha256 = "0i31a0id7f48qm7gypspcrasm6d4rfy7r2yl04qvg2kpwp858fs4";
+    };
+  };
+  tomoki1207.pdf = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tomoki1207";
+      name = "pdf";
+      version = "1.2.0";
+      sha256 = "1bcj546bp0w4yndd0qxwr8grhiwjd1jvf33jgmpm0j96y34vcszz";
+    };
+  };
+  tuttieee.emacs-mcx = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-azuretools";
-      name = "vscode-docker";
-      version = "1.22.0";
-      sha256 = "12qfwfqaa6nxm6gg2g7g4m001lh57bbhhbpyawxqk81qnjw3vipr";
+      publisher = "tuttieee";
+      name = "emacs-mcx";
+      version = "0.44.0";
+      sha256 = "08xm6csswkwmv652sjvy623rbkhks1xc4vd7v69g2vy3ydcgjn73";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  ms-dotnettools.csharp = buildVscodeMarketplaceExtension {
+  tyriar.sort-lines = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-dotnettools";
-      name = "csharp";
-      version = "1.25.0";
-      sha256 = "1majiy1y2rynpmxgfa4j7c6l7pw1i24mbridp4ral7pmk9n06kjq";
+      publisher = "tyriar";
+      name = "sort-lines";
+      version = "1.9.1";
+      sha256 = "0dds99j6awdxb0ipm15g543a5b6f0hr00q9rz961n0zkyawgdlcb";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  ms-kubernetes-tools.vscode-kubernetes-tools = buildVscodeMarketplaceExtension {
+  usernamehw.errorlens = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-kubernetes-tools";
-      name = "vscode-kubernetes-tools";
-      version = "1.3.10";
-      sha256 = "0jxscmgvpsm36zjdy99y218dj7wv19jsrqap8h0saks0l0k44via";
+      publisher = "usernamehw";
+      name = "errorlens";
+      version = "3.5.1";
+      sha256 = "17xbbr5hjrs67yazicb9qillbkp3wnaccjpnl1jlp07s0n7q4f8f";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  ms-vscode.cpptools = buildVscodeMarketplaceExtension {
+  vadimcn.vscode-lldb = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-vscode";
-      name = "cpptools";
-      version = "1.11.0";
-      sha256 = "0vdqx2vvk038rd8jk5wl0wxqjipp4mff5v741ncybv3ly3cifs14";
+      publisher = "vadimcn";
+      name = "vscode-lldb";
+      version = "1.7.0";
+      sha256 = "0sdy261fkccff13i0s6kiykkwisinasxy1n23m0xmw72i9w31rhf";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  ms-vscode-remote.remote-ssh = buildVscodeMarketplaceExtension {
+  valentjn.vscode-ltex = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-vscode-remote";
-      name = "remote-ssh";
-      version = "0.83.2022062315";
-      sha256 = "1k2b2pzg7nsiig6vdag61qgjnxzkb77628cc3sli7d35gq7hqmkf";
+      publisher = "valentjn";
+      name = "vscode-ltex";
+      version = "13.1.0";
+      sha256 = "15qm97i9l65v3x0zxl1895ilazz2jk2wmizbj7kmds613jz7d46c";
     };
+    meta.license = [ lib.licenses.mpl20 ];
   };
-  ms-vscode.theme-tomorrowkit = buildVscodeMarketplaceExtension {
+  viktorqvarfordt.vscode-pitch-black-theme = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-vscode";
-      name = "theme-tomorrowkit";
-      version = "0.1.4";
-      sha256 = "0rrfpwsf2v8mra102b9wjg3wzwpxjlsk0p75g748my54cqjk1ad9";
+      publisher = "viktorqvarfordt";
+      name = "vscode-pitch-black-theme";
+      version = "1.3.0";
+      sha256 = "124bnbr8x929gx0fiyqfgf6ym2qc7y1iqv03srd0qnwdqpyyd46l";
     };
   };
-  ms-pyright.pyright = buildVscodeMarketplaceExtension {
+  vincaslt.highlight-matching-tag = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-pyright";
-      name = "pyright";
-      version = "1.1.257";
-      sha256 = "0ipxy4n0xfzd9p8cgwi0g6njsyfr1nmbl36hsdfqyfpjvbacfpgc";
+      publisher = "vincaslt";
+      name = "highlight-matching-tag";
+      version = "0.10.1";
+      sha256 = "0b9jpwiyxax783gyr9zhx7sgrdl9wffq34fi7y67vd68q9183jw1";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  ms-python.python = buildVscodeMarketplaceExtension {
+  ms-vsliveshare.vsliveshare = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-python";
-      name = "python";
-      version = "2022.9.11821004";
-      sha256 = "07k1rnshcd0dlbm9zv6qmm3wi22xyk6rb4sk7g6kcid21axnvwap";
+      publisher = "ms-vsliveshare";
+      name = "vsliveshare";
+      version = "1.0.5625";
+      sha256 = "09dwcrfjxpsx7sclmn5fkgm89g6l6z2ik9wp1acaffsfkay4cg05";
+    };
+  };
+  vscodevim.vim = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vscodevim";
+      name = "vim";
+      version = "1.23.1";
+      sha256 = "131fnicsknw4kkz299l9mdq1b0lx05ssr8sszk1apgmxxngzfz4k";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
+  vspacecode.vspacecode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vspacecode";
+      name = "vspacecode";
+      version = "0.10.9";
+      sha256 = "01d43dcd5293nlp6vskdv85h0qr8xlq8j9vdzn0vjqr133c05anp";
+    };
+  };
+  vspacecode.whichkey = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "msjsdiag";
-      name = "debugger-for-chrome";
-      version = "4.13.0";
-      sha256 = "0r6l804dyinqfk012bmaynv73f07kgnvvxf74nc83pw61vvk5jk9";
+      publisher = "vspacecode";
+      name = "whichkey";
+      version = "0.11.3";
+      sha256 = "0zix87vl2rig8wn3f6f3n6zdi0c61za3lw7xgm28sjhwwb08wxiy";
     };
   };
-  ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
+  wix.vscode-import-cost = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-toolsai";
-      name = "jupyter";
-      version = "2022.7.1001841019";
-      sha256 = "046j5rhp3d5j7i1m4qlbdmmnjf0bjdrbqbgvhw9z8j998q99kkwg";
+      publisher = "wix";
+      name = "vscode-import-cost";
+      version = "3.3.0";
+      sha256 = "0wl8vl8n0avd6nbfmis0lnlqlyh4yp3cca6kvjzgw5xxdc5bl38r";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  ms-toolsai.jupyter-renderers = buildVscodeMarketplaceExtension {
+  xadillax.viml = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-toolsai";
-      name = "jupyter-renderers";
-      version = "1.0.8";
-      sha256 = "0cci7lr947mzxdx4cf9l6v5diy4lnlr32zzg2svs41zfdmarbdni";
+      publisher = "xadillax";
+      name = "viml";
+      version = "2.1.2";
+      sha256 = "0w4br37fb2w4aqlfgvrg2ffzad7ssm3bfr3phbxvi9v9aj7m3pcz";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  ms-vscode.anycode = buildVscodeMarketplaceExtension {
+  xaver.clang-format = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "xaver";
+      name = "clang-format";
+      version = "1.9.0";
+      sha256 = "0bwc4lpcjq1x73kwd6kxr674v3rb0d2cjj65g3r69y7gfs8yzl5b";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  xyz.local-history = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "xyz";
+      name = "local-history";
+      version = "1.8.1";
+      sha256 = "1mfmnbdv76nvwg4xs3rgsqbxk8hw9zr1b61har9c3pbk9r4cay7v";
+    };
+  };
+  yzhang.markdown-all-in-one = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ms-vscode";
-      name = "anycode";
-      version = "0.0.68";
-      sha256 = "13qhp7s5p8lb14kb5q3nrirxh7cz2bhak5nzf7bmh4har9kdjcgf";
+      publisher = "yzhang";
+      name = "markdown-all-in-one";
+      version = "3.4.3";
+      sha256 = "0z0sdb5vmx1waln5k9fk6s6lj1pzpcm3hwm4xc47jz62iq8930m3";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  mvllow.rose-pine = buildVscodeMarketplaceExtension {
+  zhuangtongfa.material-theme = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "mvllow";
-      name = "rose-pine";
-      version = "2.3.0";
-      sha256 = "08vnasx5b3yrwnxsxzkcdaw8w4ybr3mx2jrap3g7fsvqsvv2pqhd";
+      publisher = "zhuangtongfa";
+      name = "material-theme";
+      version = "3.15.2";
+      sha256 = "058md25509l9nlgicab59rv13alyksbnf6gm55b8yhkbxx6pm079";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  njpwerner.autodocstring = buildVscodeMarketplaceExtension {
+  WakaTime.vscode-wakatime = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "njpwerner";
-      name = "autodocstring";
-      version = "0.6.1";
-      sha256 = "11vsvr3pggr6xn7hnljins286x6f5am48lx4x8knyg8r7dp1r39l";
+      publisher = "WakaTime";
+      name = "vscode-wakatime";
+      version = "18.1.6";
+      sha256 = "15ldc9774jgwqlw5qfrdmpmgdyvps2rkn2lh7v2f0w457x9h52lx";
     };
+    meta.license = [ lib.licenses.bsd3 ];
+  };
+  wholroyd.jinja = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "wholroyd";
+      name = "jinja";
+      version = "0.0.8";
+      sha256 = "1ln9gly5bb7nvbziilnay4q448h9npdh7sd9xy277122h0qawkci";
+    };
+    meta.license = [ lib.licenses.mit ];
   };
-  octref.vetur = buildVscodeMarketplaceExtension {
+  zxh404.vscode-proto3 = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "octref";
-      name = "vetur";
-      version = "0.35.0";
-      sha256 = "1l1w83yix8ya7si2g3w64mczh0m992c0cp2q0262qp3y0gspnm2j";
+      publisher = "zxh404";
+      name = "vscode-proto3";
+      version = "0.5.5";
+      sha256 = "08gjq2ww7pjr3ck9pyp5kdr0q6hxxjy3gg87aklplbc9bkfb0vqj";
     };
   };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
index 4e125444ce0c..47611c68e81b 100644
--- a/pkgs/applications/editors/vscode/extensions/overrides.nix
+++ b/pkgs/applications/editors/vscode/extensions/overrides.nix
@@ -9,6 +9,11 @@
 , racket-minimal
 , alejandra
 , python3Packages
+, jdk
+, shellcheck
+, fetchurl
+, llvmPackages_8
+, protobuf
 }:
 
 let inherit (lib) maintainers licenses;
@@ -95,11 +100,11 @@ self: super: {
   coenraads.bracket-pair-colorizer-2.meta.license = licenses.mit;
   coolbear.systemd-unit-file.meta.maintainers = with maintainers; [ kamadorueda ];
   cweijan.vscode-database-client2.meta.license = licenses.mit;
-  daohong-emilio.yash.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  daohong-emilio.yash.meta.maintainers = with maintainers; [ kamadorueda ];
   davidanson.vscode-markdownlint.meta.maintainers = with maintainers; [ datafoo ];
   davidlday.languagetool-linter.meta.maintainers = with maintainers; [ ebbertd ];
   denoland.vscode-deno.meta.maintainers = with maintainers; [ ratsclub ];
-  disneystreaming.smithy.meta.license = lib.licenses.asl20;
+  disneystreaming.smithy.meta.license = licenses.asl20;
   divyanshuagrawal.competitive-programming-helper.meta.maintainers = with maintainers; [ arcticlimer ];
   dotjoshjohnson.xml.meta.license = licenses.mit;
   eamodio.gitlens.meta = {
@@ -107,7 +112,7 @@ self: super: {
     maintainers = with maintainers; [ ratsclub ];
   };
   editorconfig.editorconfig.meta.maintainers = with maintainers; [ dbirks ];
-  edonet.vscode-command-runner.meta.license = lib.licenses.mit;
+  edonet.vscode-command-runner.meta.license = licenses.mit;
   elmtooling.elm-ls-vscode.meta.maintainers = with maintainers; [ mcwitt ];
   esbenp.prettier-vscode.meta.maintainers = with maintainers; [ datafoo ];
   eugleo.magic-racket = buildVscodeMarketplaceExtension {
@@ -145,7 +150,7 @@ self: super: {
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
   };
-  jkillian.custom-local-formatters.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  jkillian.custom-local-formatters.meta.maintainers = with maintainers; [ kamadorueda ];
   github.copilot.meta.license = licenses.unfree;
   github.github-vscode-theme.meta.maintainers = with maintainers; [ hugolgst ];
   hashicorp.terraform = callPackage ./terraform { };
@@ -207,17 +212,17 @@ self: super: {
       meta = with lib; {
         description = "CloudFormation Linter IDE integration, autocompletion, and documentation";
         homepage = "https://github.com/aws-cloudformation/cfn-lint-visual-studio-code";
-        license = lib.licenses.asl20;
+        license = licenses.asl20;
         maintainers = with maintainers; [ wolfangaukang ];
       };
     };
-  lokalise.i18n-ally.meta.license = lib.licenses.mit;
-  mads-hartmann.bash-ide-vscode.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  lokalise.i18n-ally.meta.license = licenses.mit;
+  mads-hartmann.bash-ide-vscode.meta.maintainers = with maintainers; [ kamadorueda ];
   mattn.lisp.meta.maintainers = with maintainers; [ kamadorueda ];
-  mhutchie.git-graph.meta.license = lib.licenses.mit;
-  mishkinf.goto-next-previous-member.meta.license = lib.licenses.mit;
-  mskelton.one-dark-theme.meta.license = lib.licenses.mit;
-  ms-azuretools.vscode-docker.meta.license = lib.licenses.mit;
+  mhutchie.git-graph.meta.license = licenses.mit;
+  mishkinf.goto-next-previous-member.meta.license = licenses.mit;
+  mskelton.one-dark-theme.meta.license = licenses.mit;
+  ms-azuretools.vscode-docker.meta.license = licenses.mit;
   ms-ceintl = callPackage ./language-packs.nix { }; # non-English language packs
   ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp { };
   ms-vscode.cpptools = callPackage ./cpptools { };
@@ -230,9 +235,9 @@ self: super: {
   ms-python.python = callPackage ./python {
     extractNuGet = callPackage ./python/extract-nuget.nix { };
   };
-  msjsdiag.debugger-for-chrome.meta.license = lib.licenses.mit;
+  msjsdiag.debugger-for-chrome.meta.license = licenses.mit;
   ms-toolsai.jupyter = callPackage ./ms-toolsai-jupyter { };
-  ms-vscode.anycode.meta.license = lib.licenses.mit;
+  ms-vscode.anycode.meta.license = licenses.mit;
   # Search for "latest" doesn't seem to work for this extension.
   naumovs.color-highlight = buildVscodeMarketplaceExtension {
     mktplcRef = {
@@ -254,5 +259,115 @@ self: super: {
     license = licenses.mit;
     maintainers = with maintainers; [ kamadorueda ];
   };
-  octref.vetur.meta.license = lib.licenses.mit;
+  octref.vetur.meta.license = licenses.mit;
+  oderwat.indent-rainbow.meta.maintainers = with maintainers; [ imgabe ];
+  phoenixframework.phoenix.meta.maintainers = with maintainers; [ superherointj ];
+  redhat.java = {
+    buildInputs = [ jdk ];
+    meta = {
+      license = licenses.epl20;
+      broken = lib.versionOlder jdk.version "11";
+    };
+  };
+  rust-lang.rust-analyzer = callPackage ./rust-analyzer { };
+  ocamllabs.ocaml-platform.meta.maintainers = with maintainers; [ ratsclub ];
+  pkief.material-icon-theme.meta.license = licenses.mit;
+  pkief.material-product-icons.meta.license = licenses.mit;
+  prisma.prisma.meta.maintainers = with maintainers; [ superherointj ];
+  ryu1kn.partial-diff.meta.license = licenses.mit;
+  scala-lang.scala.meta.license = licenses.mit;
+  serayuzgur.crates.meta.license = licenses.mit;
+  shardulm94.trailing-spaces.meta.maintainers = with maintainers; [ kamadorueda ];
+  silvenon.mdx.meta.license = licenses.mit;
+  skellock.just.meta.maintainers = with maintainers; [ maximsmol ];
+  skyapps.fish-vscode.meta.license = licenses.mit;
+  slevesque.vscode-multiclip.meta.license = licenses.mit;
+  stefanjarina.vscode-eex-snippets.meta.maintainers = with maintainers; [ superherointj ];
+  stephlin.vscode-tmux-keybinding.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ dbirks ];
+  };
+  stkb.rewrap.meta = {
+    license = licenses.asl20;
+    maintainers = with maintainers; [ datafoo ];
+  };
+  streetsidesoftware.code-spell-checker.meta.maintainers = with maintainers; [ datafoo ];
+  svsool.markdown-memo.meta.maintainers = with maintainers; [ ratsclub ];
+  tabnine.tabnine-vscode.meta.license = licenses.mit;
+  tamasfe.even-better-toml.meta.license = licenses.mit;
+  theangryepicbanana.language-pascal.meta.maintainers = with maintainers; [ superherointj ];
+  timonwong.shellcheck = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "shellcheck";
+      publisher = "timonwong";
+      version = "0.19.3";
+      sha256 = "0l8fbim19jgcdgxxgidnhdczxvhls920vrffwrac8k1y34lgfl3v";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
+    '';
+    meta = {
+      license = licenses.mit;
+    };
+  };
+  tobiasalthoff.atom-material-theme.meta.license = licenses.mit;
+  tomoki1207.pdf.meta.license = licenses.mit;
+  usernamehw.errorlens.meta.maintainers = with maintainers; [ imgabe ];
+  vadimcn.vscode-lldb = callPackage ./vscode-lldb { };
+  valentjn.vscode-ltex = vscode-utils.buildVscodeMarketplaceExtension rec {
+    mktplcRef = {
+      name = "vscode-ltex";
+      publisher = "valentjn";
+      version = "13.1.0";
+    };
+
+    vsix = fetchurl {
+      name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
+      url = "https://github.com/valentjn/vscode-ltex/releases/download/${mktplcRef.version}/vscode-ltex-${mktplcRef.version}-offline-linux-x64.vsix";
+      sha256 = "1nlrijjwc35n1xgb5lgnr4yvlgfcxd0vdj93ip8lv2xi8x1ni5f6";
+    };
+
+    nativeBuildInputs = [ jq moreutils ];
+
+    buildInputs = [ jdk ];
+
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration.properties."ltex.java.path".default = "${jdk}"' package.json | sponge package.json
+    '';
+
+    meta = with lib; {
+      license = licenses.mpl20;
+      maintainers = [ maintainers._0xbe7a ];
+    };
+  };
+  viktorqvarfordt.vscode-pitch-black-theme.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ wolfangaukang ];
+  };
+  ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
+  vspacecode.vspacecode.meta.license = licenses.mit;
+  vspacecode.whichkey.meta.license = lib.licenses.mit;
+  xaver.clang-format.meta.maintainers = [ maintainers.zeratax ];
+  xyz.local-history.meta.license = lib.licenses.mit;
+  llvm-org.lldb-vscode = llvmPackages_8.lldb;
+  WakaTime.vscode-wakatime = callPackage ./wakatime { };
+  zxh404.vscode-proto3 = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-proto3";
+      publisher = "zxh404";
+      version = "0.5.4";
+      sha256 = "08dfl5h1k6s542qw5qx2czm1wb37ck9w2vpjz44kp2az352nmksb";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration.properties.protoc.properties.path.default = "${protobuf}/bin/protoc"' package.json | sponge package.json
+    '';
+    meta = {
+      license = lib.licenses.mit;
+    };
+  };
 }
