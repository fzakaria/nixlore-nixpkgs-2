From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] add overrides for up to 100 extensions
Date: Sat, 19 Feb 2022 23:46:54 +0000
Message-ID: <160978.patch.58e3e66b4ae8@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/58e3e66b4ae86be3368dce8edc211642b898c8bb
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  14 +-
 .../editors/vscode/extensions/exceptions.txt  |   2 -
 .../extensions/extension-names-full.txt       | 206 ------------
 .../vscode/extensions/extension-names.txt     | 102 +++++-
 .../editors/vscode/extensions/generate.scala  |  13 +-
 .../editors/vscode/extensions/generated.nix   | 293 +++++++++++++++++-
 .../editors/vscode/extensions/overrides.nix   | 154 +++++++++
 7 files changed, 560 insertions(+), 224 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/extension-names-full.txt

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5cf28b62c91b..4a5a72b496af 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -29,18 +29,22 @@ let
   # "${mktplcRef.publisher}.${mktplcRef.name}".
   #
   baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
-    (callPackage ./_maintainers/generated.nix { inherit buildVscodeMarketplaceExtension; });
+    (callPackage ./generated.nix { inherit buildVscodeMarketplaceExtension; });
 
+  overrides = callPackage ./overrides.nix { };
   aliases = self: super: {
     # aliases
     ms-vscode = lib.recursiveUpdate super.ms-vscode { inherit (super.golang) go; };
+    Arjun = super.arjun;
+    b4dm4n = lib.recursiveUpdate super.b4dm4n { vscode-nixpkgs-fmt = super.b4dm4n.nixpkgs-fmt; };
+    eugleo.magic-racket = super.evzen-wybitul.magic-racket;
+    jpoissonnier.vscode-styled-components = super.jpoissonnier.vscode-styled-components;
+    elixir-lsp.vscode-elixir-ls = super.JakeBecker.elixir-ls;
+    jakebecker.elixir-ls = super.JakeBecker.elixir-ls;
   };
 
-  # TODO: add overrides overlay, so that we can have a generated.nix
-  # then apply extension specific modifcations to packages.
-
   # overlays will be applied left to right, overrides should come after aliases.
-  overlays = lib.optionals config.allowAliases [ aliases ];
+  overlays = (lib.optionals config.allowAliases [ aliases ]) ++ [ overrides ];
 
   toFix = lib.foldl' (lib.flip lib.extends) baseExtensions overlays;
 in
diff --git a/pkgs/applications/editors/vscode/extensions/exceptions.txt b/pkgs/applications/editors/vscode/extensions/exceptions.txt
index 3a4bec891a84..dbaad8910ead 100644
--- a/pkgs/applications/editors/vscode/extensions/exceptions.txt
+++ b/pkgs/applications/editors/vscode/extensions/exceptions.txt
@@ -1,7 +1,5 @@
 # todo walk through these
 
-b4dm4n.vscode-nixpkgs-fmt -> b4dm4n.nixpkgs-fmt
-
 eugleo.magic-racket -> evzen-wybitul.magic-racket
 elixir-lsp.vscode-elixir-ls -> removed, it was a duplicate of JakeBecker.elixir-ls
 
diff --git a/pkgs/applications/editors/vscode/extensions/extension-names-full.txt b/pkgs/applications/editors/vscode/extensions/extension-names-full.txt
deleted file mode 100644
index 07a0147a1c24..000000000000
--- a/pkgs/applications/editors/vscode/extensions/extension-names-full.txt
+++ /dev/null
@@ -1,206 +0,0 @@
-Arjun.swagger-viewer
-WakaTime.vscode-wakatime
-1Password.op-vscode
-4ops.terraform
-a5huynh.vscode-ron
-adpyke.codesnap
-alanz.vscode-hie-server
-alefragnani.bookmarks
-alefragnani.project-manager
-alexdima.copy-relative-path
-alygin.vscode-tlaplus
-Angular.ng-template
-antfu.icons-carbon
-antfu.slidev
-Antyos.openscad
-apollographql.vscode-apollo
-arcticicestudio.nord-visual-studio-code
-arrterian.nix-env-selector
-asciidoctor.asciidoctor-vscode
-asvetliakov.vscode-neovim
-attilabuti.brainfuck-syntax
-B4dM4n.nixpkgs-fmt
-baccata.scaladex-search
-badochov.ocaml-formatter
-bbenoist.Nix
-benfradet.vscode-unison
-betterthantomorrow.calva
-bierner.emojisense
-bierner.markdown-checkbox
-bierner.markdown-emoji
-bierner.markdown-mermaid
-bodil.file-browser
-bradlc.vscode-tailwindcss
-brettm12345.nixfmt-vscode
-bungcip.better-toml
-chenglou92.rescript-vscode
-christian-kohler.path-intellisense
-cmschuetz12.wal
-codezombiech.gitignore
-CoenraadS.bracket-pair-colorizer
-CoenraadS.bracket-pair-colorizer-2
-coolbear.systemd-unit-file
-cweijan.vscode-database-client2
-daohong-emilio.yash
-DavidAnson.vscode-markdownlint
-davidlday.languagetool-linter
-dbaeumer.vscode-eslint
-denoland.vscode-deno
-dhall.dhall-lang
-dhall.vscode-dhall-lsp-server
-disneystreaming.smithy
-DivyanshuAgrawal.competitive-programming-helper
-donjayamanne.githistory
-dotjoshjohnson.xml
-dracula-theme.theme-dracula
-eamodio.gitlens
-EditorConfig.EditorConfig
-edonet.vscode-command-runner
-eg2.vscode-npm-script
-JakeBecker.elixir-ls
-Elmtooling.elm-ls-vscode
-emmanuelbeziat.vscode-great-icons
-esbenp.prettier-vscode
-ethansk.restore-terminals
-evzen-wybitul.magic-racket
-faustinoaq.lex-flex-yacc-bison
-file-icons.file-icons
-foam.foam-vscode
-formulahendry.auto-close-tag
-formulahendry.auto-rename-tag
-formulahendry.code-runner
-foxundermoon.shell-format
-freebroccolo.reasonml
-gencer.html-slim-scss-css-class-completion
-github.copilot
-github.github-vscode-theme
-github.vscode-pull-request-github
-gitlab.gitlab-workflow
-golang.Go
-grapecity.gc-excelviewer
-GraphQL.vscode-graphql
-Gruntfuggly.todo-tree
-hashicorp.terraform
-haskell.haskell
-HookyQR.beautify
-humao.rest-client
-IBM.output-colorizer
-iciclesoft.workspacesort
-influxdata.flux
-Ionide.Ionide-fsharp
-irongeek.vscode-env
-JakeBecker.elixir-ls
-James-Yu.latex-workshop
-jdinhlife.gruvbox
-jkillian.custom-local-formatters
-jnoortheen.nix-ide
-jock.svg
-johnpapa.vscode-peacock
-jpoissonnier.vscode-styled-components
-justusadam.language-haskell
-kahole.magit
-kamadorueda.alejandra
-kamikillerto.vscode-colorize
-kddejong.vscode-cfn-lint
-kubukoz.nickel-syntax
-llvm-vs-code-extensions.vscode-clangd
-Lokalise.i18n-ally
-mads-hartmann.bash-ide-vscode
-marp-team.marp-vscode
-rust-lang.rust-analyzer
-mattn.lisp
-mechatroner.rainbow-csv
-mhutchie.git-graph
-mikestead.dotenv
-mishkinf.goto-next-previous-member
-ms-azuretools.vscode-docker
-MS-CEINTL.vscode-language-pack-cs
-MS-CEINTL.vscode-language-pack-de
-MS-CEINTL.vscode-language-pack-es
-MS-CEINTL.vscode-language-pack-fr
-MS-CEINTL.vscode-language-pack-it
-MS-CEINTL.vscode-language-pack-ja
-MS-CEINTL.vscode-language-pack-ko
-MS-CEINTL.vscode-language-pack-pt-BR
-MS-CEINTL.vscode-language-pack-qps-ploc
-MS-CEINTL.vscode-language-pack-ru
-MS-CEINTL.vscode-language-pack-tr
-MS-CEINTL.vscode-language-pack-zh-hans
-MS-CEINTL.vscode-language-pack-zh-hant
-ms-dotnettools.csharp
-ms-kubernetes-tools.vscode-kubernetes-tools
-ms-pyright.pyright
-ms-python.python
-MS-python.vscode-pylance
-ms-toolsai.jupyter
-ms-toolsai.jupyter-renderers
-ms-vscode.anycode
-ms-vscode.cpptools
-golang.Go
-ms-vscode.Theme-TomorrowKit
-ms-vscode-remote.remote-ssh
-ms-vsliveshare.vsliveshare
-msjsdiag.debugger-for-chrome
-mskelton.one-dark-theme
-mvllow.rose-pine
-naumovs.color-highlight
-njpwerner.autodocstring
-ocamllabs.ocaml-platform
-octref.vetur
-oderwat.indent-rainbow
-phoenixframework.phoenix
-PKief.material-icon-theme
-PKief.material-product-icons
-Prisma.prisma
-redhat.java
-redhat.vscode-yaml
-richie5um2.snake-trail
-rioj7.commandOnAllFiles
-ritwickdey.liveserver
-roman.ayu-next
-rubbersheep.gi
-Rubymaniac.vscode-paste-and-indent
-rust-lang.rust-analyzer
-ryu1kn.partial-diff
-scala-lang.scala
-scalameta.metals
-serayuzgur.crates
-shardulm94.trailing-spaces
-shyykoserhiy.vscode-spotify
-silvenon.mdx
-skellock.just
-skyapps.fish-vscode
-slevesque.vscode-multiclip
-spywhere.guides
-stefanjarina.vscode-eex-snippets
-stephlin.vscode-tmux-keybinding
-stkb.rewrap
-streetsidesoftware.code-spell-checker
-svelte.svelte-vscode
-svsool.markdown-memo
-tabnine.tabnine-vscode
-takayama.vscode-qq
-tamasfe.even-better-toml
-theangryepicbanana.language-pascal
-tiehuis.zig
-timonwong.shellcheck
-tobiasalthoff.atom-material-theme
-tomoki1207.pdf
-tuttieee.emacs-mcx
-Tyriar.sort-lines
-usernamehw.errorlens
-vadimcn.vscode-lldb
-valentjn.vscode-ltex
-ViktorQvarfordt.vscode-pitch-black-theme
-vincaslt.highlight-matching-tag
-vscodevim.vim
-VSpaceCode.vspacecode
-VSpaceCode.whichkey
-wholroyd.jinja
-wix.vscode-import-cost
-xadillax.viml
-xaver.clang-format
-xyz.local-history
-yzhang.markdown-all-in-one
-zhuangtongfa.material-theme
-zxh404.vscode-proto3
diff --git a/pkgs/applications/editors/vscode/extensions/extension-names.txt b/pkgs/applications/editors/vscode/extensions/extension-names.txt
index 2864c9d4b2d5..fdaa2f748574 100644
--- a/pkgs/applications/editors/vscode/extensions/extension-names.txt
+++ b/pkgs/applications/editors/vscode/extensions/extension-names.txt
@@ -1 +1,101 @@
-1Password.op-vscode
+#1Password.op-vscode
+#4ops.terraform
+#a5huynh.vscode-ron
+#alanz.vscode-hie-server
+#adpyke.codesnap
+#alefragnani.bookmarks
+#alefragnani.project-manager
+#alexdima.copy-relative-path
+#alygin.vscode-tlaplus
+#angular.ng-template
+#antfu.icons-carbon
+#antfu.slidev
+#antyos.openscad
+#apollographql.vscode-apollo
+#arcticicestudio.nord-visual-studio-code
+#arjun.swagger-viewer
+#arrterian.nix-env-selector
+#asciidoctor.asciidoctor-vscode
+#asvetliakov.vscode-neovim
+attilabuti.brainfuck-syntax
+#ms-python.vscode-pylance
+#b4dm4n.nixpkgs-fmt
+#baccata.scaladex-search
+#badochov.ocaml-formatter
+#bbenoist.nix
+#benfradet.vscode-unison
+#betterthantomorrow.calva
+#bodil.file-browser
+#bierner.emojisense
+#bierner.markdown-checkbox
+#bierner.markdown-emoji
+#bierner.markdown-mermaid
+#bradlc.vscode-tailwindcss
+#brettm12345.nixfmt-vscode
+#bungcip.better-toml
+#chenglou92.rescript-vscode
+#christian-kohler.path-intellisense
+#cmschuetz12.wal
+#codezombiech.gitignore
+#coenraads.bracket-pair-colorizer
+#coenraads.bracket-pair-colorizer-2
+#coolbear.systemd-unit-file
+#cweijan.vscode-database-client2
+#dbaeumer.vscode-eslint
+#daohong-emilio.yash
+#davidanson.vscode-markdownlint
+#davidlday.languagetool-linter
+#denoland.vscode-deno
+#dhall.dhall-lang
+#dhall.vscode-dhall-lsp-server
+#disneystreaming.smithy
+#divyanshuagrawal.competitive-programming-helper
+#donjayamanne.githistory
+#dotjoshjohnson.xml
+#dracula-theme.theme-dracula
+#eamodio.gitlens
+#editorconfig.editorconfig
+#edonet.vscode-command-runner
+#eg2.vscode-npm-script
+#elmtooling.elm-ls-vscode
+#emmanuelbeziat.vscode-great-icons
+#esbenp.prettier-vscode
+#ethansk.restore-terminals - todo: no license https://github.com/EthanSK/restore-terminals-vscode/issues/24
+#evzen-wybitul.magic-racket
+#faustinoaq.lex-flex-yacc-bison
+#file-icons.file-icons
+#foam.foam-vscode
+#formulahendry.auto-close-tag
+#formulahendry.auto-rename-tag
+#formulahendry.code-runner
+#foxundermoon.shell-format
+#freebroccolo.reasonml
+#gencer.html-slim-scss-css-class-completion
+#gitlab.gitlab-workflow
+#grapecity.gc-excelviewer
+#humao.rest-client
+#jkillian.custom-local-formatters
+#kamikillerto.vscode-colorize
+#github.copilot
+#github.github-vscode-theme
+#github.vscode-pull-request-github
+#golang.go
+#graphql.vscode-graphql
+#gruntfuggly.todo-tree
+#haskell.haskell
+#hashicorp.terraform
+#hookyqr.beautify
+#ibm.output-colorizer
+#iciclesoft.workspacesort
+#ionide.ionide-fsharp
+#JakeBecker.elixir-ls
+#influxdata.flux
+#irongeek.vscode-env
+#jakebecker.elixir-ls
+#james-yu.latex-workshop
+#jdinhlife.gruvbox
+#jnoortheen.nix-ide
+#jock.svg
+#johnpapa.vscode-peacock
+#styled-components.vscode-styled-components
+#justusadam.language-haskell
diff --git a/pkgs/applications/editors/vscode/extensions/generate.scala b/pkgs/applications/editors/vscode/extensions/generate.scala
index 9c78496d138d..08ecdc946b1d 100644
--- a/pkgs/applications/editors/vscode/extensions/generate.scala
+++ b/pkgs/applications/editors/vscode/extensions/generate.scala
@@ -60,7 +60,9 @@ val nixLicenses =
     "MPL-2.0" -> List("mpl20"),
     "BSD-3-Clause" -> List("bsd3"),
     "Unlicense" -> List("unlicense"),
-    "MIT OR Apache-2.0" -> List("mit", "asl20")
+    "MIT OR Apache-2.0" -> List("mit", "asl20"),
+    "GPL-3.0" -> List("gpl3"),
+    "GPL-3.0-or-later" -> List("gpl3Plus")
   )
 
 case class Extension(
@@ -71,16 +73,15 @@ case class Extension(
     license: Option[String]
 ) {
   def metaString = license match
-    case None => ""
     case Some(nixLicenses(knownLicenses)) =>
       s"""
       |  meta.license = ${knownLicenses
         .map(l => s"lib.licenses.$l")
         .mkString("[ ", " ", " ]")};""".stripMargin
-    case Some(unknownLicense) =>
+    case other =>
       // side effect
       println(
-        s"${Console.YELLOW}Unknown license for $publisher.$name: $unknownLicense${Console.RESET}"
+        s"${Console.YELLOW}Unknown license for $publisher.$name: $other${Console.RESET}. Add it in overrides.nix."
       )
       ""
 
@@ -123,7 +124,9 @@ object Generator extends IOApp.Simple:
     .readAll(Path("./extension-names.txt"))
     .through(fs2.text.utf8.decode)
     .through(fs2.text.lines)
-    .filterNot(_.trim.isEmpty)
+    .map(_.trim)
+    .filterNot(_.isEmpty)
+    .filterNot(_.startsWith("#"))
 
   def run =
     allExtensions
diff --git a/pkgs/applications/editors/vscode/extensions/generated.nix b/pkgs/applications/editors/vscode/extensions/generated.nix
index 95a516ec7195..2490678b35b1 100644
--- a/pkgs/applications/editors/vscode/extensions/generated.nix
+++ b/pkgs/applications/editors/vscode/extensions/generated.nix
@@ -1,12 +1,295 @@
 { buildVscodeMarketplaceExtension, lib }:
 {
-  _1Password.op-vscode = buildVscodeMarketplaceExtension {
+  attilabuti.brainfuck-syntax = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "1Password";
-      name = "op-vscode";
-      version = "1.0.0";
-      sha256 = "1q4wp3gkgv6lb0kq8qqvd2bzx52w8ya790dwzs8jp3waflzr7qk5";
+      publisher = "attilabuti";
+      name = "brainfuck-syntax";
+      version = "0.0.1";
+      sha256 = "10dif892p04f2nqxv6cnmhzfqlbw412ns5p3msg80smnhqg6bik5";
     };
     meta.license = [ lib.licenses.mit ];
   };
+  chenglou92.rescript-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "chenglou92";
+      name = "rescript-vscode";
+      version = "1.3.0";
+      sha256 = "0y9icaxhfwlg8gl3wlx5g3ipxmk5f0warki3gg7ga8x9acabn22a";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  foxundermoon.shell-format = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "foxundermoon";
+      name = "shell-format";
+      version = "7.2.2";
+      sha256 = "00wc0y2wpdjs2pbxm6wj9ghhfsvxyzhw1vjvrnn1jfyl4wh3krvi";
+    };
+  };
+  freebroccolo.reasonml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "freebroccolo";
+      name = "reasonml";
+      version = "1.0.38";
+      sha256 = "1nay6qs9vcxd85ra4bv93gg3aqg3r2wmcnqmcsy9n8pg1ds1vngd";
+    };
+    meta.license = [ lib.licenses.asl20 ];
+  };
+  gencer.html-slim-scss-css-class-completion = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "gencer";
+      name = "html-slim-scss-css-class-completion";
+      version = "1.7.8";
+      sha256 = "18qws35qvnl0ahk5sxh4mzkw0ib788y1l97ijmpjszs0cd4bfsa6";
+    };
+  };
+  gitlab.gitlab-workflow = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "gitlab";
+      name = "gitlab-workflow";
+      version = "3.47.2";
+      sha256 = "1nzaj7sxhbr3hliy7pixhy3xv5pjhha0yix67pa82d6syz5ggqjm";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "grapecity";
+      name = "gc-excelviewer";
+      version = "4.2.55";
+      sha256 = "0wavsr1jmi8fli0839livcvl04sj0gc657kcm8nf2a4865jplyf8";
+    };
+  };
+  humao.rest-client = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "humao";
+      name = "rest-client";
+      version = "0.25.0";
+      sha256 = "1j2gzagl5hyy7ry4nn595z0xzr7wbaq9qrm32p0fj1bgk3r6ib5z";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jkillian";
+      name = "custom-local-formatters";
+      version = "0.0.6";
+      sha256 = "1xvz4kxws7d7snd6diidrsmz0c5mm9iz8ihiw1vg65r2x8xf900m";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  kamikillerto.vscode-colorize = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "kamikillerto";
+      name = "vscode-colorize";
+      version = "0.11.1";
+      sha256 = "1h82b1jz86k2qznprng5066afinkrd7j3738a56idqr3vvvqnbsm";
+    };
+    meta.license = [ lib.licenses.asl20 ];
+  };
+  github.copilot = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "github";
+      name = "copilot";
+      version = "1.31.6194";
+      sha256 = "1305l7alabs8bw6yj7m3pcvihbrag1gmmmg80pb0qxzgj7g2xdd1";
+    };
+  };
+  github.github-vscode-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "github";
+      name = "github-vscode-theme";
+      version = "6.0.0";
+      sha256 = "1vakkwnw43my74j7yjp30kfmmbc37jmr3qia5lvg8sbws3fq40jj";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  github.vscode-pull-request-github = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "github";
+      name = "vscode-pull-request-github";
+      version = "0.45.2022063009";
+      sha256 = "1q69l1m9m4jkb809ivmdd63r3c4rfq7zjsj7qmr0sxvks5ypcvyj";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  golang.go = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "golang";
+      name = "go";
+      version = "0.34.1";
+      sha256 = "0q0xgmv7g77rnx8mzvaws5lh6za98h9hks06yhyzbc98ylba3gff";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  graphql.vscode-graphql = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "graphql";
+      name = "vscode-graphql";
+      version = "0.4.13";
+      sha256 = "19cym6cbhh25xxvj7fa1qrrq78wwac6ah4vlbh6pp0rbsjy2hc8l";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  gruntfuggly.todo-tree = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "gruntfuggly";
+      name = "todo-tree";
+      version = "0.0.215";
+      sha256 = "0lyaijsvi1gqidpn8mnnfc0qsnd7an8qg5p2m7l24c767gllkbsq";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  haskell.haskell = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "haskell";
+      name = "haskell";
+      version = "2.2.0";
+      sha256 = "0qgp93m5d5kz7bxlnvlshcd8ms5ag48nk5hb37x02giqcavg4qv0";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  hashicorp.terraform = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "hashicorp";
+      name = "terraform";
+      version = "2.23.0";
+      sha256 = "1vgrchpgp3g69rynjvbv0a4p4rwsbgifvr3pi76xw4fwzw8s3zfy";
+    };
+    meta.license = [ lib.licenses.mpl20 ];
+  };
+  hookyqr.beautify = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "hookyqr";
+      name = "beautify";
+      version = "1.5.0";
+      sha256 = "1c0kfavdwgwham92xrh0gnyxkrl9qlkpv39l1yhrldn8vd10fj5i";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ibm.output-colorizer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ibm";
+      name = "output-colorizer";
+      version = "0.1.2";
+      sha256 = "0i9kpnlk3naycc7k8gmcxas3s06d67wxr3nnyv5hxmsnsx5sfvb7";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  iciclesoft.workspacesort = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "iciclesoft";
+      name = "workspacesort";
+      version = "1.6.2";
+      sha256 = "0skv1wvj65qw595mwqm5g4y2kg3lbcmzh9s9bf8b3q7bhj1c3j36";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ionide.ionide-fsharp = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ionide";
+      name = "ionide-fsharp";
+      version = "6.0.6";
+      sha256 = "1x2v1k10a58n3lh7mszwmgj9pqhlisa88mrbrykmabrsai1sy1c9";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  JakeBecker.elixir-ls = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "JakeBecker";
+      name = "elixir-ls";
+      version = "0.10.0";
+      sha256 = "0klvw14jg3hrb4xcdsp0zrjbqrygrbhphqzb9hx1qa7anp2d8wwb";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  influxdata.flux = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "influxdata";
+      name = "flux";
+      version = "1.0.4";
+      sha256 = "102aqijsxpm8h24afv921rb0slfxmigq5b0psm9c18p44wxr30i8";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  irongeek.vscode-env = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "irongeek";
+      name = "vscode-env";
+      version = "0.1.0";
+      sha256 = "1ygfx1p38dqpk032n3x0591i274a63axh992gn6z1d45ag9bs6ji";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jakebecker.elixir-ls = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jakebecker";
+      name = "elixir-ls";
+      version = "0.10.0";
+      sha256 = "0klvw14jg3hrb4xcdsp0zrjbqrygrbhphqzb9hx1qa7anp2d8wwb";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  james-yu.latex-workshop = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "james-yu";
+      name = "latex-workshop";
+      version = "8.27.2";
+      sha256 = "1aq98sqmfsglr0mi1ls4xp7fikhq61ammq9awg3bfcp5r3lx7jxi";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jdinhlife.gruvbox = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jdinhlife";
+      name = "gruvbox";
+      version = "1.7.0";
+      sha256 = "176q9zbsxhvk5bxwd7pza1xv6vcrdksx9559mxp22ik2sdxp460v";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jnoortheen.nix-ide = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jnoortheen";
+      name = "nix-ide";
+      version = "0.1.20";
+      sha256 = "16mmivdssjky11gmih7zp99d41m09r0ii43n17d4i6xwivagi9a3";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jock.svg = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jock";
+      name = "svg";
+      version = "1.4.18";
+      sha256 = "09mximd6c843nclk8yi6brg3kkpyxz96ln0mnmgplw34lfqwm0rh";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  johnpapa.vscode-peacock = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "johnpapa";
+      name = "vscode-peacock";
+      version = "4.0.1";
+      sha256 = "1ckm0i8hkfh6zd7bmw1k0fbr3ynn148nbzpxm88whsdhm4wxi1d1";
+    };
+  };
+  styled-components.vscode-styled-components = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "styled-components";
+      name = "vscode-styled-components";
+      version = "1.7.4";
+      sha256 = "0qx1mvvw0bqa0psm35yxv9lvzw40bp8syjx4sp13502hg63r4h7n";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  justusadam.language-haskell = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "justusadam";
+      name = "language-haskell";
+      version = "3.6.0";
+      sha256 = "115y86w6n2bi33g1xh6ipz92jz5797d3d00mr4k8dv5fz76d35dd";
+    };
+    meta.license = [ lib.licenses.bsd3 ];
+  };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
index 478c7b68b5e5..5aeb78421185 100644
--- a/pkgs/applications/editors/vscode/extensions/overrides.nix
+++ b/pkgs/applications/editors/vscode/extensions/overrides.nix
@@ -1,3 +1,157 @@
+{ lib
+, asciidoctor
+, vscode-utils
+, jq
+, moreutils
+, nixpkgs-fmt
+, clojure-lsp
+, callPackage
+, racket-minimal
+}:
+
+let inherit (lib) maintainers licenses;
+  inherit (vscode-utils) fetchVsixFromVscodeMarketplace buildVscodeMarketplaceExtension;
+
+in
+# note: this doesn't seem to work well with aliases, gonna need help on that
 self: super: {
+  _4ops.terraform.meta.maintainers = with maintainers; [ kamadorueda ];
+  angular.ng-template.meta.maintainers = with maintainers; [ ratsclub ];
+  antyos.openscad.meta.license = licenses.gpl3;
+  apollographql.vscode-apollo.meta.maintainers = with maintainers; [ datafoo ];
+  arcticicestudio.nord-visual-studio-code.meta.maintainers = with maintainers; [ imgabe ];
+  arjun.swagger-viewer.meta.license = licenses.mit;
+  asciidoctor.asciidoctor-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "asciidoctor-vscode";
+      publisher = "asciidoctor";
+      version = "2.8.9";
+      sha256 = "1xkxx5i3nhd0dzqhhdmx0li5jifsgfhv0p5h7xwsscz3gzgsdcyb";
+    };
+
+    postPatch = ''
+      substituteInPlace dist/src/text-parser.js \
+        --replace "get('asciidoctor_command', 'asciidoctor')" \
+                  "get('asciidoctor_command', '${asciidoctor}/bin/asciidoctor')"
+      substituteInPlace dist/src/commands/exportAsPDF.js \
+        --replace "get('asciidoctorpdf_command', 'asciidoctor-pdf')" \
+                  "get('asciidoctorpdf_command', '${asciidoctor}/bin/asciidoctor-pdf')"
+    '';
+
+    meta = with lib; {
+      license = licenses.mit;
+    };
+  };
 
+  asvetliakov.vscode-neovim.meta.license = licenses.mit;
+  attilabuti.brainfuck-syntax.meta.maintainers = with maintainers; [ superherointj ];
+  ms-python.vscode-pylance.meta.license = licenses.unfree;
+  b4dm4n.nixpkgs-fmt = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "nixpkgs-fmt";
+      publisher = "B4dM4n";
+      version = "0.0.1";
+      sha256 = "sha256-vz2kU36B1xkLci2QwLpl/SBEhfSWltIDJ1r7SorHcr8=";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json | sponge package.json
+    '';
+    meta = with lib; {
+      license = licenses.mit;
+    };
+  };
+  baccata.scaladex-search.meta.license = licenses.asl20;
+  badochov.ocaml-formatter.meta.maintainers = with maintainers; [ superherointj ];
+  bbenoist.nix.meta.license = licenses.mit;
+  betterthantomorrow.calva = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "calva";
+      publisher = "betterthantomorrow";
+      version = "2.0.205";
+      sha256 = "sha256-umnG1uLB42fUNKjANaKcABjVmqbdOQakd/6TPsEpF9c";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${clojure-lsp}/bin/clojure-lsp"' package.json | sponge package.json
+    '';
+    meta = with lib; {
+      license = licenses.mit;
+    };
+  };
+  bodil.file-browser.license = licenses.lgpl3Plus;
+  bungcip.better-toml.maintainers = with maintainers; [ datafoo ];
+  chenglou92.rescript-vscode = callPackage ./rescript { };
+  christian-kohler.path-intellisense.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ imgabe ];
+  };
+  cmschuetz12.wal.meta.license = licenses.mit;
+  coenraads.bracket-pair-colorizer.meta.license = licenses.mit;
+  coenraads.bracket-pair-colorizer-2.meta.license = licenses.mit;
+  coolbear.systemd-unit-file.meta.maintainers = with maintainers; [ kamadorueda ];
+  cweijan.vscode-database-client2.meta.license = licenses.mit;
+  daohong-emilio.yash.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  davidanson.vscode-markdownlint.meta.maintainers = with maintainers; [ datafoo ];
+  davidlday.languagetool-linter.meta.maintainers = with maintainers; [ ebbertd ];
+  denoland.vscode-deno.meta.maintainers = with maintainers; [ ratsclub ];
+  disneystreaming.smithy.meta.license = lib.licenses.asl20;
+  divyanshuagrawal.competitive-programming-helper.meta.maintainers = with maintainers; [ arcticlimer ];
+  dotjoshjohnson.xml.meta.license = licenses.mit;
+  eamodio.gitlens.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ ratsclub ];
+  };
+  editorconfig.editorconfig.meta.maintainers = with maintainers; [ dbirks ];
+  edonet.vscode-command-runner.meta.license = lib.licenses.mit;
+  elmtooling.elm-ls-vscode.meta.maintainers = with maintainers; [ mcwitt ];
+  esbenp.prettier-vscode.meta.maintainers = with maintainers; [ datafoo ];
+  eugleo.magic-racket = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "magic-racket";
+      publisher = "evzen-wybitul";
+      version = "0.5.7";
+      sha256 = "sha256-34/H0WgM73yzuOGU2w6Ipq7KuEBuN1bykcLGuvzY3mU=";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+      jq '.contributes.configuration.properties."magic-racket.general.racketPath".default = "${racket-minimal}/bin/racket"' package.json | sponge package.json
+    '';
+    meta = with lib; {
+      changelog = "https://marketplace.visualstudio.com/items/evzen-wybitul.magic-racket/changelog";
+      description = "The best coding experience for Racket in VS Code ";
+      downloadPage = "https://marketplace.visualstudio.com/items?itemName=evzen-wybitul.magic-racket";
+      homepage = "https://github.com/Eugleo/magic-racket";
+      license = licenses.agpl3Only;
+    };
+  };
+  faustinoaq.lex-flex-yacc-bison.meta.maintainers = with maintainers; [ emilytrau ];
+  foam.foam-vscode.meta.maintainers = with maintainers; [ ratsclub ];
+  foxundermoon.shell-format.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ dbirks ];
+  };
+  gencer.html-slim-scss-css-class-completion.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+  gitlab.gitlab-workflow.meta.maintainers = with maintainers; [ superherointj ];
+  grapecity.gc-excelviewer.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ kamadorueda ];
+  };
+  jkillian.custom-local-formatters.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  github.copilot.meta.license = licenses.unfree;
+  github.github-vscode-theme.meta.maintainers = with maintainers; [ hugolgst ];
+  hashicorp.terraform = callPackage ./terraform { };
+  iciclesoft.workspacesort.meta.maintainers = with maintainers; [ dbirks ];
+  ionide.ionide-fsharp.meta.maintainers = with maintainers; [ ratsclub ];
+  irongeek.vscode-env.meta.maintainers = with maintainers; [ superherointj ];
+  jakebecker.elixir-ls.meta.maintainers = with maintainers; [ datafoo ];
+  jdinhlife.gruvbox.meta.maintainers = with maintainers; [ imgabe ];
+  jnoortheen.nix-ide.meta.maintainers = with maintainers; [ SuperSandro2000 ];
+  johnpapa.vscode-peacock.meta.license = licenses.mit;
 }
