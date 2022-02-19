From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] WIP: generate vscode extensions
Date: Sat, 19 Feb 2022 23:46:50 +0000
Message-ID: <160978.patch.3ff1fa29d940@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/3ff1fa29d940b3f853ff80cd09481c5fe9c53073
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode-extensions/_maintainers/.gitignore |    3 +
 .../_maintainers/.scalafmt.conf               |    2 +
 .../_maintainers/exceptions.txt               |   15 +
 .../_maintainers/extension-names.txt          |  179 ++
 .../_maintainers/generate-shell.nix           |    3 +
 .../_maintainers/generate.scala               |  180 ++
 .../_maintainers/generated.nix                | 1539 ++++++++++++
 pkgs/misc/vscode-extensions/default.nix       | 2169 +----------------
 8 files changed, 1922 insertions(+), 2168 deletions(-)
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/.gitignore
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/.scalafmt.conf
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/exceptions.txt
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/extension-names.txt
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/generate-shell.nix
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/generate.scala
 create mode 100644 pkgs/misc/vscode-extensions/_maintainers/generated.nix

diff --git a/pkgs/misc/vscode-extensions/_maintainers/.gitignore b/pkgs/misc/vscode-extensions/_maintainers/.gitignore
new file mode 100644
index 000000000000..983a5f3b6034
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/.gitignore
@@ -0,0 +1,3 @@
+.scala-build
+.bsp
+.metals
diff --git a/pkgs/misc/vscode-extensions/_maintainers/.scalafmt.conf b/pkgs/misc/vscode-extensions/_maintainers/.scalafmt.conf
new file mode 100644
index 000000000000..f754f59929f9
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/.scalafmt.conf
@@ -0,0 +1,2 @@
+version = "3.4.0"
+runner.dialect = scala3
diff --git a/pkgs/misc/vscode-extensions/_maintainers/exceptions.txt b/pkgs/misc/vscode-extensions/_maintainers/exceptions.txt
new file mode 100644
index 000000000000..3a4bec891a84
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/exceptions.txt
@@ -0,0 +1,15 @@
+# todo walk through these
+
+b4dm4n.vscode-nixpkgs-fmt -> b4dm4n.nixpkgs-fmt
+
+eugleo.magic-racket -> evzen-wybitul.magic-racket
+elixir-lsp.vscode-elixir-ls -> removed, it was a duplicate of JakeBecker.elixir-ls
+
+jpoissonnier.vscode-styled-components doesn't exist, moving to styled-components.vscode-styled-components
+
+why is this even here:
+llvm-org.lldb-vscode = llvmPackages_8.lldb
+
+ms-vscode.go -> should be an alias for golang.go
+
+# licenses: some are missing and will need to be added
diff --git a/pkgs/misc/vscode-extensions/_maintainers/extension-names.txt b/pkgs/misc/vscode-extensions/_maintainers/extension-names.txt
new file mode 100644
index 000000000000..817b03a66b96
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/extension-names.txt
@@ -0,0 +1,179 @@
+4ops.terraform
+Arjun.swagger-viewer
+WakaTime.vscode-wakatime
+a5huynh.vscode-ron
+alanz.vscode-hie-server
+alefragnani.project-manager
+alexdima.copy-relative-path
+alygin.vscode-tlaplus
+angular.ng-template
+antfu.icons-carbon
+antfu.slidev
+antyos.openscad
+apollographql.vscode-apollo
+arcticicestudio.nord-visual-studio-code
+arrterian.nix-env-selector
+asciidoctor.asciidoctor-vscode
+asvetliakov.vscode-neovim
+b4dm4n.nixpkgs-fmt
+baccata.scaladex-search
+bbenoist.nix
+benfradet.vscode-unison
+betterthantomorrow.calva
+bodil.file-browser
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
+davidanson.vscode-markdownlint
+davidlday.languagetool-linter
+dbaeumer.vscode-eslint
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
+ethansk.restore-terminals
+evzen-wybitul.magic-racket
+faustinoaq.lex-flex-yacc-bison
+file-icons.file-icons
+foam.foam-vscode
+formulahendry.auto-close-tag
+formulahendry.auto-rename-tag
+formulahendry.code-runner
+foxundermoon.shell-format
+freebroccolo.reasonml
+github.copilot
+github.github-vscode-theme
+github.vscode-pull-request-github
+golang.go
+graphql.vscode-graphql
+gruntfuggly.todo-tree
+hashicorp.terraform
+haskell.haskell
+hookyqr.beautify
+humao.rest-client
+ibm.output-colorizer
+iciclesoft.workspacesort
+influxdata.flux
+ionide.ionide-fsharp
+jakebecker.elixir-ls
+james-yu.latex-workshop
+jdinhlife.gruvbox
+jkillian.custom-local-formatters
+jnoortheen.nix-ide
+jock.svg
+johnpapa.vscode-peacock
+justusadam.language-haskell
+kahole.magit
+kamadorueda.alejandra
+kamikillerto.vscode-colorize
+kubukoz.nickel-syntax
+llvm-vs-code-extensions.vscode-clangd
+lokalise.i18n-ally
+mads-hartmann.bash-ide-vscode
+matklad.rust-analyzer
+mechatroner.rainbow-csv
+mhutchie.git-graph
+mikestead.dotenv
+mishkinf.goto-next-previous-member
+ms-azuretools.vscode-docker
+ms-ceintl.vscode-language-pack-cs
+ms-ceintl.vscode-language-pack-de
+ms-ceintl.vscode-language-pack-es
+ms-ceintl.vscode-language-pack-fr
+ms-ceintl.vscode-language-pack-it
+ms-ceintl.vscode-language-pack-ja
+ms-ceintl.vscode-language-pack-ko
+ms-ceintl.vscode-language-pack-pt-br
+ms-ceintl.vscode-language-pack-qps-ploc
+ms-ceintl.vscode-language-pack-ru
+ms-ceintl.vscode-language-pack-tr
+ms-ceintl.vscode-language-pack-zh-hans
+ms-ceintl.vscode-language-pack-zh-hant
+ms-dotnettools.csharp
+ms-kubernetes-tools.vscode-kubernetes-tools
+ms-pyright.pyright
+ms-python.python
+ms-python.vscode-pylance
+ms-toolsai.jupyter
+ms-toolsai.jupyter-renderers
+ms-vscode-remote.remote-ssh
+ms-vscode.anycode
+ms-vscode.cpptools
+ms-vscode.theme-tomorrowkit
+ms-vsliveshare.vsliveshare
+msjsdiag.debugger-for-chrome
+mskelton.one-dark-theme
+mvllow.rose-pine
+naumovs.color-highlight
+ocamllabs.ocaml-platform
+octref.vetur
+oderwat.indent-rainbow
+pkief.material-icon-theme
+pkief.material-product-icons
+redhat.java
+redhat.vscode-yaml
+rioj7.commandOnAllFiles
+ritwickdey.liveserver
+roman.ayu-next
+rubbersheep.gi
+rubymaniac.vscode-paste-and-indent
+ryu1kn.partial-diff
+scala-lang.scala
+scalameta.metals
+serayuzgur.crates
+shardulm94.trailing-spaces
+shyykoserhiy.vscode-spotify
+silvenon.mdx
+skyapps.fish-vscode
+slevesque.vscode-multiclip
+spywhere.guides
+stephlin.vscode-tmux-keybinding
+stkb.rewrap
+streetsidesoftware.code-spell-checker
+styled-components.vscode-styled-components
+svelte.svelte-vscode
+svsool.markdown-memo
+tabnine.tabnine-vscode
+takayama.vscode-qq
+tamasfe.even-better-toml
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
+vscodevim.vim
+vspacecode.vspacecode
+vspacecode.whichkey
+wholroyd.jinja
+wix.vscode-import-cost
+xadillax.viml
+xaver.clang-format
+xyz.local-history
+yzhang.markdown-all-in-one
+zhuangtongfa.material-theme
+zxh404.vscode-proto3
diff --git a/pkgs/misc/vscode-extensions/_maintainers/generate-shell.nix b/pkgs/misc/vscode-extensions/_maintainers/generate-shell.nix
new file mode 100644
index 000000000000..01baa41870a0
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/generate-shell.nix
@@ -0,0 +1,3 @@
+{ pkgs ? import ../../../.. { } }:
+
+pkgs.mkShell { packages = [ pkgs.scala-cli ]; }
diff --git a/pkgs/misc/vscode-extensions/_maintainers/generate.scala b/pkgs/misc/vscode-extensions/_maintainers/generate.scala
new file mode 100644
index 000000000000..9c78496d138d
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/generate.scala
@@ -0,0 +1,180 @@
+//> using scala "3.1.1"
+//> using lib "org.http4s::http4s-ember-client:0.23.10"
+//> using lib "org.http4s::http4s-circe:0.23.10"
+//> using lib "io.circe::circe-generic:0.14.1"
+import org.http4s.client.dsl.io._
+import org.http4s.client.Client
+import org.http4s.Uri
+import org.http4s.Method.GET
+import cats.effect.IO
+import org.http4s.circe.CirceEntityCodec._
+import io.circe.generic.auto._
+import cats.effect.IOApp
+import org.http4s.ember.client.EmberClientBuilder
+import fs2.io.file.Files
+import fs2.io.file.Path
+import org.http4s.client.middleware.Logger
+import org.http4s.client.middleware.Retry
+import org.http4s.client.middleware.RetryPolicy
+import scala.concurrent.duration._
+import cats.implicits._
+import cats.data.NonEmptyList
+
+def nixPrefetchExtension(
+    publisher: String,
+    name: String,
+    version: String
+): IO[String] =
+  import sys.process._
+
+  val url =
+    s"https://$publisher.gallery.vsassets.io/_apis/public/gallery/publisher/$publisher/extension/$name/$version/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
+
+  IO.interruptibleMany(s"nix-prefetch-url $url".!!.trim)
+
+def manifest(
+    publisher: String,
+    name: String
+)(c: Client[IO]): IO[Manifest] =
+  import org.http4s.circe.CirceEntityCodec._
+
+  val url = Uri.unsafeFromString(
+    s"https://$publisher.gallery.vsassets.io/_apis/public/gallery/publisher/$publisher/extension/$name/latest/assetbyname/Microsoft.VisualStudio.Code.Manifest"
+  )
+
+  c.expect[Manifest](GET(url)).onError { case e =>
+    cats.effect.std
+      .Console[IO]
+      .errorln(
+        s"Couldn't get extension version for $publisher.$name"
+      )
+  }
+
+final case class Manifest(version: String, license: Option[String])
+
+val nixLicenses =
+  Map(
+    "MIT" -> List("mit"),
+    "Apache-2.0" -> List("asl20"),
+    "EPL-2.0" -> List("epl20"),
+    "MPL-2.0" -> List("mpl20"),
+    "BSD-3-Clause" -> List("bsd3"),
+    "Unlicense" -> List("unlicense"),
+    "MIT OR Apache-2.0" -> List("mit", "asl20")
+  )
+
+case class Extension(
+    publisher: String,
+    name: String,
+    version: String,
+    sha256: String,
+    license: Option[String]
+) {
+  def metaString = license match
+    case None => ""
+    case Some(nixLicenses(knownLicenses)) =>
+      s"""
+      |  meta.license = ${knownLicenses
+        .map(l => s"lib.licenses.$l")
+        .mkString("[ ", " ", " ]")};""".stripMargin
+    case Some(unknownLicense) =>
+      // side effect
+      println(
+        s"${Console.YELLOW}Unknown license for $publisher.$name: $unknownLicense${Console.RESET}"
+      )
+      ""
+
+  def renderNix: String =
+    s"""${escape(publisher)}.$name = buildVscodeMarketplaceExtension {
+      |  mktplcRef = {
+      |    publisher = "${publisher}";
+      |    name = "${name}";
+      |    version = "${version}";
+      |    sha256 = "${sha256}";
+      |  };$metaString
+      |};""".stripMargin
+}
+
+def escape(publisher: String): String =
+  if (publisher.head.isDigit) s"_$publisher" else publisher
+
+def indentLeft(text: String, chars: Int): String =
+  text.linesIterator.map(line => s"${" " * chars}$line").mkString("\n")
+
+def surround(before: String, after: String): fs2.Pipe[IO, String, String] =
+  fs2.Stream.emit(before) ++ _ ++ fs2.Stream.emit(after)
+
+object Generator extends IOApp.Simple:
+  val clientResource = EmberClientBuilder
+    .default[IO]
+    .build
+    .map(
+      Retry[IO](RetryPolicy(RetryPolicy.exponentialBackoff(10.seconds, 10)))
+    )
+    .map(
+      Logger(
+        logHeaders = false,
+        logBody = false,
+        logAction = Some(IO.println(_: String))
+      )
+    )
+
+  val allExtensions = Files[IO]
+    .readAll(Path("./extension-names.txt"))
+    .through(fs2.text.utf8.decode)
+    .through(fs2.text.lines)
+    .filterNot(_.trim.isEmpty)
+
+  def run =
+    allExtensions
+      .as(1)
+      .foldMonoid
+      .flatMap { totalCount =>
+        fs2.Stream
+          .resource(clientResource)
+          .flatMap { client =>
+            allExtensions
+              .map { case s"$publisher.$name" =>
+                (publisher, name)
+              }
+              .parEvalMap(
+                // max concurrent requests
+                10
+              ) { case (publisher, name) =>
+                for {
+                  manifest <- manifest(publisher, name)(client)
+                  _ <- IO.println(
+                    s"$publisher.$name: ${manifest.version} (license ${manifest.license})"
+                  )
+                  sha256 <- nixPrefetchExtension(
+                    publisher,
+                    name,
+                    manifest.version
+                  )
+                } yield Extension(
+                  publisher,
+                  name,
+                  manifest.version,
+                  sha256,
+                  manifest.license
+                )
+              }
+              .zipWithIndex
+              .evalMap { case (item, i) =>
+                val percent = ((i.toDouble / totalCount) * 100).round
+
+                IO.println(
+                  s"${Console.GREEN}Fetched $i/$totalCount extensions ($percent%)${Console.RESET}"
+                ).as(item)
+              }
+          }
+      }
+      .map(_.renderNix)
+      .map(indentLeft(_, 2))
+      .through(surround("{ buildVscodeMarketplaceExtension, lib }:\n{", "}\n"))
+      .intersperse("\n")
+      .through(fs2.text.utf8.encode)
+      .through(Files[IO].writeAll(Path("./generated.nix")))
+      .compile
+      .drain
+end Generator
diff --git a/pkgs/misc/vscode-extensions/_maintainers/generated.nix b/pkgs/misc/vscode-extensions/_maintainers/generated.nix
new file mode 100644
index 000000000000..677daa6b7cc8
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/generated.nix
@@ -0,0 +1,1539 @@
+{ buildVscodeMarketplaceExtension, lib }:
+{
+  _4ops.terraform = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "4ops";
+      name = "terraform";
+      version = "0.2.2";
+      sha256 = "1f62sck05gvjp7bb6zv34mdbk57y0c9h1av9kp62vjfqggv4zdpf";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  Arjun.swagger-viewer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "Arjun";
+      name = "swagger-viewer";
+      version = "3.1.2";
+      sha256 = "1cjvc99x1q5w3i2vnbxrsl5a1dr9gb3s6s9lnwn6mq5db6iz1nlm";
+    };
+  };
+  WakaTime.vscode-wakatime = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "WakaTime";
+      name = "vscode-wakatime";
+      version = "18.0.6";
+      sha256 = "127w3150qgm5wbjrpi4fvs5a3jwhv7kbr3sfm8wf9274zv91mlvs";
+    };
+    meta.license = [ lib.licenses.bsd3 ];
+  };
+  a5huynh.vscode-ron = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "a5huynh";
+      name = "vscode-ron";
+      version = "0.9.0";
+      sha256 = "0d3p50mhqp550fmj662d3xklj14gvzvhszm2hlqvx4h28v222z97";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  alanz.vscode-hie-server = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "alanz";
+      name = "vscode-hie-server";
+      version = "0.2.1";
+      sha256 = "1ql3ynar7fm1dhsf6kb44bw5d9pi1d8p9fmjv5p96iz8x7n3w47x";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  alefragnani.project-manager = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "alefragnani";
+      name = "project-manager";
+      version = "12.5.0";
+      sha256 = "0v2zckwqyl33jwpzjr8i3p3v1xldkindsyip8v7rs1pcmqmpv1dq";
+    };
+  };
+  alexdima.copy-relative-path = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "alexdima";
+      name = "copy-relative-path";
+      version = "0.0.2";
+      sha256 = "06g601n9d6wyyiz659w60phgm011gn9jj5fy0gf5wpi2bljk3vcn";
+    };
+  };
+  alygin.vscode-tlaplus = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "alygin";
+      name = "vscode-tlaplus";
+      version = "1.5.4";
+      sha256 = "0mf98244z6wzb0vj6qdm3idgr2sr5086x7ss2khaxlrziif395dx";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  angular.ng-template = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "angular";
+      name = "ng-template";
+      version = "13.2.3";
+      sha256 = "1pj0am6z97sbyqgg8l2yxai7g5k99lx3anjgz8mjm5nmp5svpwgm";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  antfu.icons-carbon = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "antfu";
+      name = "icons-carbon";
+      version = "0.2.4";
+      sha256 = "0q04bkj36ccv4x2dg2k9wfwhik9611h9qv4vmamq4zzjfa5rdb8w";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  antfu.slidev = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "antfu";
+      name = "slidev";
+      version = "0.3.3";
+      sha256 = "0pqiwcvn5c8kwqlmz4ribwwra69gbiqvz41ig4fh29hkyh078rfk";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  antyos.openscad = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "antyos";
+      name = "openscad";
+      version = "1.1.1";
+      sha256 = "1adcw9jj3npk3l6lnlfgji2l529c4s5xp9jl748r9naiy3w3dpjv";
+    };
+  };
+  apollographql.vscode-apollo = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "apollographql";
+      name = "vscode-apollo";
+      version = "1.19.9";
+      sha256 = "16i3fv9fr77vzqh38v21x5fqm8xpkpk5w2wxw7mbfhiflws776l8";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  arcticicestudio.nord-visual-studio-code = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "arcticicestudio";
+      name = "nord-visual-studio-code";
+      version = "0.19.0";
+      sha256 = "05bmzrmkw9syv2wxqlfddc3phjads6ql2grknws85fcqzqbfl1kb";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  arrterian.nix-env-selector = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "arrterian";
+      name = "nix-env-selector";
+      version = "1.0.7";
+      sha256 = "0mralimyzhyp4x9q98x3ck64ifbjqdp8cxcami7clvdvkmf8hxhf";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  asciidoctor.asciidoctor-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "asciidoctor";
+      name = "asciidoctor-vscode";
+      version = "2.9.5";
+      sha256 = "14xlxw1cpi54faix3dai7m3zl9akd202cqc8vs9prf3ddqd2dani";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  asvetliakov.vscode-neovim = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "asvetliakov";
+      name = "vscode-neovim";
+      version = "0.0.83";
+      sha256 = "1giybf12p0h0fm950w9bwvzdk77771zfkylrqs9h0lhbdzr92qbl";
+    };
+  };
+  b4dm4n.nixpkgs-fmt = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "b4dm4n";
+      name = "nixpkgs-fmt";
+      version = "0.0.1";
+      sha256 = "1gvjqy54myss4w1x55lnyj2l887xcnxc141df85ikmw1gr9s8gdz";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  baccata.scaladex-search = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "baccata";
+      name = "scaladex-search";
+      version = "0.2.0";
+      sha256 = "0xbikwlrascmn9nzyl4fxb2ql1dczd00ragp30a3yv8bax173bnz";
+    };
+  };
+  bbenoist.nix = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "bbenoist";
+      name = "nix";
+      version = "1.0.1";
+      sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
+    };
+  };
+  benfradet.vscode-unison = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "benfradet";
+      name = "vscode-unison";
+      version = "0.3.0";
+      sha256 = "1x80s8l8djchg17553aiwaf4b49hf6awiayk49wyii0i26hlpjk1";
+    };
+    meta.license = [ lib.licenses.asl20 ];
+  };
+  betterthantomorrow.calva = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "betterthantomorrow";
+      name = "calva";
+      version = "2.0.243";
+      sha256 = "1kcrf95fgk9jppaal9sxwcwi0sws2kbyhdif55gka8s9mqzw9yc0";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  bodil.file-browser = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "bodil";
+      name = "file-browser";
+      version = "0.2.10";
+      sha256 = "1gw46sq49nm85i0mnbrlnl0fg09qi72fqsl46wgd16zf86djyvj5";
+    };
+  };
+  bradlc.vscode-tailwindcss = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "bradlc";
+      name = "vscode-tailwindcss";
+      version = "0.7.7";
+      sha256 = "08ghx6y5rxfnzxlpb623gb70qhiwa3dqgmy8zac1ywh4nwmi64x9";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  brettm12345.nixfmt-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "brettm12345";
+      name = "nixfmt-vscode";
+      version = "0.0.1";
+      sha256 = "07w35c69vk1l6vipnq3qfack36qcszqxn8j3v332bl0w6m02aa7k";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  bungcip.better-toml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "bungcip";
+      name = "better-toml";
+      version = "0.3.2";
+      sha256 = "08lhzhrn6p0xwi0hcyp6lj9bvpfj87vr99klzsiy8ji7621dzql3";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  chenglou92.rescript-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "chenglou92";
+      name = "rescript-vscode";
+      version = "1.2.1";
+      sha256 = "0n2xd2rm5i5slnn9sh9rsd73ij5bdddncaqy05h6iqa9mf81mxpg";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  christian-kohler.path-intellisense = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "christian-kohler";
+      name = "path-intellisense";
+      version = "2.8.0";
+      sha256 = "04vardis9k6yzaha5hhhv16c3z6np48adih46xj88y83ipvg5z2l";
+    };
+  };
+  cmschuetz12.wal = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "cmschuetz12";
+      name = "wal";
+      version = "0.1.0";
+      sha256 = "0q089jnzqzhjfnv0vlb5kf747s3mgz64r7q3zscl66zb2pz5q4zd";
+    };
+  };
+  codezombiech.gitignore = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "codezombiech";
+      name = "gitignore";
+      version = "0.7.0";
+      sha256 = "0fm4sxx1cb679vn4v85dw8dfp5x0p74m9p2b56gqkvdap0f2q351";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  coenraads.bracket-pair-colorizer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "coenraads";
+      name = "bracket-pair-colorizer";
+      version = "1.0.62";
+      sha256 = "0zck9kzajfx0jl85mfaz4l92x8m1rkwq2vlz0w91kr2wq8im62lb";
+    };
+  };
+  coenraads.bracket-pair-colorizer-2 = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "coenraads";
+      name = "bracket-pair-colorizer-2";
+      version = "0.2.2";
+      sha256 = "0zcbs7h801agfs2cggk1cz8m8j0i2ypmgznkgw17lcx3zisll9ad";
+    };
+  };
+  coolbear.systemd-unit-file = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "coolbear";
+      name = "systemd-unit-file";
+      version = "1.0.6";
+      sha256 = "0sc0zsdnxi4wfdlmaqwb6k2qc21dgwx6ipvri36x7agk7m8m4736";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  cweijan.vscode-database-client2 = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "cweijan";
+      name = "vscode-database-client2";
+      version = "4.6.0";
+      sha256 = "0s18zzm6b16fa4mgyvc88crikxnfhg7gacni26cxmcr7w9dwmc5p";
+    };
+  };
+  davidanson.vscode-markdownlint = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "davidanson";
+      name = "vscode-markdownlint";
+      version = "0.46.0";
+      sha256 = "1jgdw548in4vnqqqzvhkxwz9ph28r8r3cy0bs18znr77lzxw8nyq";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  davidlday.languagetool-linter = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "davidlday";
+      name = "languagetool-linter";
+      version = "0.19.0";
+      sha256 = "0m8pylm306mjx9nr0xhd8n0w6s00vqcj0ky15z4h3kz96l4vmfkj";
+    };
+    meta.license = [ lib.licenses.asl20 ];
+  };
+  dbaeumer.vscode-eslint = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "dbaeumer";
+      name = "vscode-eslint";
+      version = "2.2.3";
+      sha256 = "0sl9d85wbac3h79a5y5mcv0rhcz8azcamyiiyix0b7klcr80v56d";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  denoland.vscode-deno = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "denoland";
+      name = "vscode-deno";
+      version = "3.10.1";
+      sha256 = "0cxz75190a3z59lvkmghcbkyvlj86xjr0hqlhx1yl886zjsv9gwa";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  dhall.dhall-lang = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "dhall";
+      name = "dhall-lang";
+      version = "0.0.4";
+      sha256 = "0sa04srhqmngmw71slnrapi2xay0arj42j4gkan8i11n7bfi1xpf";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  dhall.vscode-dhall-lsp-server = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "dhall";
+      name = "vscode-dhall-lsp-server";
+      version = "0.0.4";
+      sha256 = "1zin7s827bpf9yvzpxpr5n6mv0b5rhh3civsqzmj52mdq365d2js";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  disneystreaming.smithy = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "disneystreaming";
+      name = "smithy";
+      version = "0.0.2";
+      sha256 = "0rdh7b5s7ynsyfrq1r1170g65q9vvvfl3qbfvbh1b38ndvj2f0yq";
+    };
+  };
+  divyanshuagrawal.competitive-programming-helper = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "divyanshuagrawal";
+      name = "competitive-programming-helper";
+      version = "5.9.1";
+      sha256 = "00pj8ldv84g020z7gsaxj9gxpja1m8vl9yxhxr7w587cbz3wg1gk";
+    };
+  };
+  donjayamanne.githistory = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "donjayamanne";
+      name = "githistory";
+      version = "0.6.19";
+      sha256 = "15s2mva9hg2pw499g890v3jycncdps2dmmrmrkj3rns8fkhjn8b3";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  dotjoshjohnson.xml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "dotjoshjohnson";
+      name = "xml";
+      version = "2.5.1";
+      sha256 = "1v4x6yhzny1f8f4jzm4g7vqmqg5bqchyx4n25mkgvw2xp6yls037";
+    };
+  };
+  dracula-theme.theme-dracula = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "dracula-theme";
+      name = "theme-dracula";
+      version = "2.24.1";
+      sha256 = "1lg038s2y3vygwcs47y37gp9dxd8zfvy6yfxi85zzl0lf8iynl1b";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  eamodio.gitlens = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "eamodio";
+      name = "gitlens";
+      version = "11.7.0";
+      sha256 = "0apjjlfdwljqih394ggz2d8m599pyyjrb0b4cfcz83601b7hk3x6";
+    };
+  };
+  editorconfig.editorconfig = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "editorconfig";
+      name = "editorconfig";
+      version = "0.16.4";
+      sha256 = "0fa4h9hk1xq6j3zfxvf483sbb4bd17fjl5cdm3rll7z9kaigdqwg";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  edonet.vscode-command-runner = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "edonet";
+      name = "vscode-command-runner";
+      version = "0.0.122";
+      sha256 = "1lvwvcs18azqhkzyvhf83ckfhfdgcqrw2gxb2myspqj59783hfpg";
+    };
+  };
+  eg2.vscode-npm-script = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "eg2";
+      name = "vscode-npm-script";
+      version = "0.3.24";
+      sha256 = "1wj7wz81i26qrdh5jnbq85lwllkqg32qf500h7n0ar9jwwnlq1sy";
+    };
+  };
+  elmtooling.elm-ls-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "elmtooling";
+      name = "elm-ls-vscode";
+      version = "2.4.1";
+      sha256 = "1idhsrl9w8sc0qk58dvmyyjbmfznk3f4gz2zl6s9ksyz9d06vfrd";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  emmanuelbeziat.vscode-great-icons = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "emmanuelbeziat";
+      name = "vscode-great-icons";
+      version = "2.1.82";
+      sha256 = "1pvsf6mscmi1zi0ak71wwbqxkcfrdhdadg78yznxc0vlwa3hs11x";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  esbenp.prettier-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "esbenp";
+      name = "prettier-vscode";
+      version = "9.2.0";
+      sha256 = "1ci17xm6mpxsbdazh0qgqk8c7h2v8ajy45d2mcslcc8gcgbkgqj4";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ethansk.restore-terminals = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ethansk";
+      name = "restore-terminals";
+      version = "1.1.6";
+      sha256 = "1j58sia9s89p43rgcnjic6lygihs452ahzw4wjygq9y82nk32a2w";
+    };
+  };
+  evzen-wybitul.magic-racket = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "evzen-wybitul";
+      name = "magic-racket";
+      version = "0.6.3";
+      sha256 = "0jzkcr7pg98kzcvfknka1pbnpd2z4x8w2ijc7icx5g539zjwa5bf";
+    };
+  };
+  faustinoaq.lex-flex-yacc-bison = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "faustinoaq";
+      name = "lex-flex-yacc-bison";
+      version = "0.0.3";
+      sha256 = "0gfc4a3pdy9lwshk2lv2hkc1kk69q64aqdgigfp6wyfwawhzam32";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  file-icons.file-icons = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "file-icons";
+      name = "file-icons";
+      version = "1.0.29";
+      sha256 = "05x45f9yaivsz8a1ahlv5m8gy2kkz71850dhdvwmgii0vljc8jc6";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  foam.foam-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "foam";
+      name = "foam-vscode";
+      version = "0.17.4";
+      sha256 = "11jhx4hm10i3drap7n2v24j1y0r5ihzvb8dd5s802nfc49i1fg3k";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "formulahendry";
+      name = "auto-close-tag";
+      version = "0.5.14";
+      sha256 = "1k4ld30fyslj89bvjh2ihwgycb0i11mn266misccbjqkci5hg1jx";
+    };
+  };
+  formulahendry.auto-rename-tag = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "formulahendry";
+      name = "auto-rename-tag";
+      version = "0.1.10";
+      sha256 = "0nyilwfs2kbf8v3v9njx1s7ppdp1472yhimiaja0c3v7piwrcymr";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  formulahendry.code-runner = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "formulahendry";
+      name = "code-runner";
+      version = "0.11.7";
+      sha256 = "0a0sha6qml6fqnaaba6qmp58rvr82v5jfjlqwhh1cyadbjaz3cjn";
+    };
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
+  github.copilot = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "github";
+      name = "copilot";
+      version = "1.7.5067";
+      sha256 = "0w776r53dr2gvy2rics992lb0ql2nml7a1z9vb6s716cv4a7gzy4";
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
+      version = "0.37.2022021709";
+      sha256 = "0jc4nmy18wnlsrkvqzgp33rmls84g2d734cbh2rw373h0zi9hmfs";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  golang.go = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "golang";
+      name = "go";
+      version = "0.31.1";
+      sha256 = "1x25x2dxcmi7h1q19qjxgnvdfzhsicq6sf6qig8jc0wg98g0gxry";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  graphql.vscode-graphql = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "graphql";
+      name = "vscode-graphql";
+      version = "0.3.50";
+      sha256 = "1yf6v2vsgmq86ysb6vxzbg2gh6vz03fsz0d0rhpvpghayrjlk5az";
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
+  hashicorp.terraform = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "hashicorp";
+      name = "terraform";
+      version = "2.19.0";
+      sha256 = "0imyddsk2hv68xqasbj1mprp66rpzarlmbq8jcqksbw4kc8drxwk";
+    };
+    meta.license = [ lib.licenses.mpl20 ];
+  };
+  haskell.haskell = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "haskell";
+      name = "haskell";
+      version = "1.8.0";
+      sha256 = "0yzcibigxlvh6ilba1jpri2irsjnvyy74vzn3rydcywfc17ifkzs";
+    };
+    meta.license = [ lib.licenses.mit ];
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
+  humao.rest-client = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "humao";
+      name = "rest-client";
+      version = "0.24.6";
+      sha256 = "196pm7gv0488bpv1lklh8hpwmdqc4yimz389gad6nsna368m4m43";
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
+  influxdata.flux = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "influxdata";
+      name = "flux";
+      version = "1.0.1";
+      sha256 = "0bqkf1mp0294q8p2qakbqshqxfc6l7f1c2y0nzy1c42sddgd64y2";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ionide.ionide-fsharp = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ionide";
+      name = "ionide-fsharp";
+      version = "5.11.0";
+      sha256 = "1z1xq3w43vj0rwrg2awn1gcn1w703g65408yfy47m7ic9pc0c4ih";
+    };
+  };
+  jakebecker.elixir-ls = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jakebecker";
+      name = "elixir-ls";
+      version = "0.9.0";
+      sha256 = "1qz8jxpzanaccd5v68z4v1344kw0iy671ksi1bmpyavinlxdkmr8";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  james-yu.latex-workshop = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "james-yu";
+      name = "latex-workshop";
+      version = "8.23.0";
+      sha256 = "1rlw3ys6kwq46jc26iirpriwvrkmxs62mxi2arcn1y72wh1fqwi0";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jdinhlife.gruvbox = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jdinhlife";
+      name = "gruvbox";
+      version = "1.5.1";
+      sha256 = "0bxwkqf73y0mlb59gy3rfps0k5fyj1yqhifidjvdaswn9z84226j";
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
+  jnoortheen.nix-ide = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jnoortheen";
+      name = "nix-ide";
+      version = "0.1.19";
+      sha256 = "1ms96ij6z4bysdhqgdaxx2znvczyhzx57iifbqws50m1c3m7pkx7";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  jock.svg = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "jock";
+      name = "svg";
+      version = "1.4.17";
+      sha256 = "1qlmcd8qrkpdabbrwq1l50f363awig63jakfqhf6l33jhkyn2g08";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  johnpapa.vscode-peacock = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "johnpapa";
+      name = "vscode-peacock";
+      version = "4.0.0";
+      sha256 = "1i65w70f0kikah1cx7m0bji6qd800jabfci0xisdqxyzaksg7ysz";
+    };
+  };
+  justusadam.language-haskell = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "justusadam";
+      name = "language-haskell";
+      version = "3.4.0";
+      sha256 = "0ab7m5jzxakjxaiwmg0jcck53vnn183589bbxh3iiylkpicrv67y";
+    };
+    meta.license = [ lib.licenses.bsd3 ];
+  };
+  kahole.magit = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "kahole";
+      name = "magit";
+      version = "0.6.26";
+      sha256 = "1ianzapb9jyhhwx6w5czqg41l6q3cb2jijg8bpnv7a2rbb3v54m1";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  kamadorueda.alejandra = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "kamadorueda";
+      name = "alejandra";
+      version = "1.0.0";
+      sha256 = "1ncjzhrc27c3cwl2cblfjvfg23hdajasx8zkbnwx5wk6m2649s88";
+    };
+    meta.license = [ lib.licenses.unlicense ];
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
+  kubukoz.nickel-syntax = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "kubukoz";
+      name = "nickel-syntax";
+      version = "0.0.1";
+      sha256 = "010zn58j9kdb2jpxmlfyyyais51pwn7v2c5cfi4051ayd02b9n3s";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  llvm-vs-code-extensions.vscode-clangd = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "llvm-vs-code-extensions";
+      name = "vscode-clangd";
+      version = "0.1.15";
+      sha256 = "0skasnc490wp0l5xzpdmwdzjr4qiy63kg2qi27060m5yqkq3h8xn";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  lokalise.i18n-ally = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "lokalise";
+      name = "i18n-ally";
+      version = "2.8.1";
+      sha256 = "0m2r3rflb6yx1y8gh9r8b7j8ia6iswhq2q4kxn7z6v8f6y5bndd0";
+    };
+  };
+  mads-hartmann.bash-ide-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mads-hartmann";
+      name = "bash-ide-vscode";
+      version = "1.11.0";
+      sha256 = "1hq41fy2v1grjrw77mbs9k6ps6gncwlydm03ipawjnsinxc9rdkp";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  matklad.rust-analyzer = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "matklad";
+      name = "rust-analyzer";
+      version = "0.3.939";
+      sha256 = "19sk7bsrm5apfdji7gv5irzv404mh3v3jync41ka1dm0jh726zi8";
+    };
+    meta.license = [ lib.licenses.mit lib.licenses.asl20 ];
+  };
+  mechatroner.rainbow-csv = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mechatroner";
+      name = "rainbow-csv";
+      version = "2.0.0";
+      sha256 = "0wjlp6lah9jb0646sbi6x305idfgydb6a51pgw4wdnni02gipbrs";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  mhutchie.git-graph = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mhutchie";
+      name = "git-graph";
+      version = "1.30.0";
+      sha256 = "000zhgzijf3h6abhv4p3cz99ykj6489wfn81j0s691prr8q9lxxh";
+    };
+  };
+  mikestead.dotenv = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mikestead";
+      name = "dotenv";
+      version = "1.0.1";
+      sha256 = "0rs57csczwx6wrs99c442qpf6vllv2fby37f3a9rhwc8sg6849vn";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  mishkinf.goto-next-previous-member = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mishkinf";
+      name = "goto-next-previous-member";
+      version = "0.0.6";
+      sha256 = "07rpnbkb51835gflf4fpr0v7fhj8hgbhsgcz2wpag8wdzdxc3025";
+    };
+  };
+  ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-azuretools";
+      name = "vscode-docker";
+      version = "1.19.0";
+      sha256 = "0qg4k5ivwa54i9f5ls1a0wl7blpymaq03dakdvvzallarip01qkf";
+    };
+  };
+  ms-ceintl.vscode-language-pack-cs = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-cs";
+      version = "1.64.7";
+      sha256 = "1p1xxsa8cif3zqlwymbqyrfyc2gnihczagr44jdcl5ml0lfhmcx0";
+    };
+  };
+  ms-ceintl.vscode-language-pack-de = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-de";
+      version = "1.64.7";
+      sha256 = "0cdg4q1xl3958s09jgz1yw89df5n5h10p1w1m1f1198sh1v44jy1";
+    };
+  };
+  ms-ceintl.vscode-language-pack-es = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-es";
+      version = "1.64.7";
+      sha256 = "0gl1bk1dffhb38p5a0i6pyqliiclxhp1aj0wp5zsdijx5jbs5rdi";
+    };
+  };
+  ms-ceintl.vscode-language-pack-fr = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-fr";
+      version = "1.64.7";
+      sha256 = "1wrlxpdqcp07ib31jbihiq6f3hcnh1aa9gkn9z9h0l74g9zljcps";
+    };
+  };
+  ms-ceintl.vscode-language-pack-it = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-it";
+      version = "1.64.7";
+      sha256 = "103n16drjdn1inf9rbvhg45sys701l66qb6qryqs8d8sfx1i34rg";
+    };
+  };
+  ms-ceintl.vscode-language-pack-ja = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-ja";
+      version = "1.64.7";
+      sha256 = "0ws7al9xvgk8zy8yqgkqmrqigs4x52syb59y1jsdjjll15khzz6x";
+    };
+  };
+  ms-ceintl.vscode-language-pack-ko = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-ko";
+      version = "1.64.7";
+      sha256 = "03c221inbd7dzj219yv6g42akx5ylk77461lihcq4rmk4zb46aa7";
+    };
+  };
+  ms-ceintl.vscode-language-pack-pt-br = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-pt-br";
+      version = "1.64.7";
+      sha256 = "1jbgi4215crqnngp6wjwwa99kinqpnhcz8z0qhyd4dh5bqcxcj10";
+    };
+  };
+  ms-ceintl.vscode-language-pack-qps-ploc = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-qps-ploc";
+      version = "1.64.7";
+      sha256 = "0kbzvjkgidnk1k4y98b6zzbxj3n72f8damghyxyskcp6lngc8ndc";
+    };
+  };
+  ms-ceintl.vscode-language-pack-ru = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-ru";
+      version = "1.64.7";
+      sha256 = "1ykxi8jclfcp31hy2s6ryy9qm5m4cmqns37yw6vafnp771ybpyv4";
+    };
+  };
+  ms-ceintl.vscode-language-pack-tr = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-tr";
+      version = "1.64.7";
+      sha256 = "038lp9974r0k43ghv1i0jilaafjlihby4z6fphwwmlw6spl12rxc";
+    };
+  };
+  ms-ceintl.vscode-language-pack-zh-hans = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-zh-hans";
+      version = "1.64.7";
+      sha256 = "0mrkkg9b69ramj4vfx45f318xn3iq205rk3h0hivycqyqc9mln5a";
+    };
+  };
+  ms-ceintl.vscode-language-pack-zh-hant = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-ceintl";
+      name = "vscode-language-pack-zh-hant";
+      version = "1.64.7";
+      sha256 = "016xz4dw6jw973dd3wxdj70vdjkpan5a6qf89991qv71q0hpwkkv";
+    };
+  };
+  ms-dotnettools.csharp = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-dotnettools";
+      name = "csharp";
+      version = "1.24.0";
+      sha256 = "07jnj05cjfs6yq28vf107r2iq9xz1y7hi83nm4x481l6nmn4nbx9";
+    };
+  };
+  ms-kubernetes-tools.vscode-kubernetes-tools = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-kubernetes-tools";
+      name = "vscode-kubernetes-tools";
+      version = "1.3.6";
+      sha256 = "0rdjh9hyjdwivnqkqdhxrpma5b41094acw1bk4bsidl9jnagggii";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ms-pyright.pyright = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-pyright";
+      name = "pyright";
+      version = "1.1.222";
+      sha256 = "0wfm4aa1cm3hf7grg423ni32zc9pmz4q7vjsqnsp24h3mi4zzia0";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ms-python.python = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-python";
+      name = "python";
+      version = "2022.0.1814523869";
+      sha256 = "0nc5s7xg8gl7b4llz3jy9xj2mg0qvcb9ldshp138y3llqfcs4di4";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ms-python.vscode-pylance = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-python";
+      name = "vscode-pylance";
+      version = "2022.2.3";
+      sha256 = "01csiyr4wc0z4ppfnn0k5higzamg5rmkfxhk5ip4id966ipbfbdl";
+    };
+  };
+  ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-toolsai";
+      name = "jupyter";
+      version = "2022.2.1010501003";
+      sha256 = "0q90yvc8z2y1sslm41yyp1vmkn4cb4ckhk5bm8xb21102xzvc48k";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ms-toolsai.jupyter-renderers = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-toolsai";
+      name = "jupyter-renderers";
+      version = "1.0.6";
+      sha256 = "0sb3ngpl4skylbmz7zbj7s79xala29wrgn1c3m4agp00ixz451fq";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  ms-vscode-remote.remote-ssh = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-vscode-remote";
+      name = "remote-ssh";
+      version = "0.75.2022021903";
+      sha256 = "1kxkkbyjw9b3999fq561c230ymfv7k8i46ccy8gyzz2lpq0nzyib";
+    };
+  };
+  ms-vscode.anycode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-vscode";
+      name = "anycode";
+      version = "0.0.57";
+      sha256 = "0fwhnp0xkg8p62xhizh7s8rvmfjirvbna0wjqyrrwr7hxcizn0jz";
+    };
+  };
+  ms-vscode.cpptools = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-vscode";
+      name = "cpptools";
+      version = "1.9.0";
+      sha256 = "09xzb01z7nbz9sdh1433vkga4sh18dbyz77yis4xbh6msv5b2qh2";
+    };
+  };
+  ms-vscode.theme-tomorrowkit = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-vscode";
+      name = "theme-tomorrowkit";
+      version = "0.1.4";
+      sha256 = "0rrfpwsf2v8mra102b9wjg3wzwpxjlsk0p75g748my54cqjk1ad9";
+    };
+  };
+  ms-vsliveshare.vsliveshare = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ms-vsliveshare";
+      name = "vsliveshare";
+      version = "1.0.5330";
+      sha256 = "18sdbd1df09q0b6b5nn8vbh2qaa17ngplgq2rbns11lw11m98jyn";
+    };
+  };
+  msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "msjsdiag";
+      name = "debugger-for-chrome";
+      version = "4.13.0";
+      sha256 = "0r6l804dyinqfk012bmaynv73f07kgnvvxf74nc83pw61vvk5jk9";
+    };
+  };
+  mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mskelton";
+      name = "one-dark-theme";
+      version = "1.14.2";
+      sha256 = "1bsk9qxvln17imy9g1j3cfghcq9g762d529iskr91fysyq81ywpa";
+    };
+  };
+  mvllow.rose-pine = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "mvllow";
+      name = "rose-pine";
+      version = "2.0.0";
+      sha256 = "1wq1i6gmczgrjdgy7s1gmby8kyvnj7ck0ig2hfrar91fwk3acngq";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  naumovs.color-highlight = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "naumovs";
+      name = "color-highlight";
+      version = "2.5.0";
+      sha256 = "0ri1rylg0r9r1kdc67815gjlq5fwnb26xpyziva6a40brrbh70vm";
+    };
+  };
+  ocamllabs.ocaml-platform = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ocamllabs";
+      name = "ocaml-platform";
+      version = "1.9.3";
+      sha256 = "1aynga6xm2ri2rlry1dxdzhg513yaykmv3cdqm82z3nbj3bnh1jg";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  octref.vetur = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "octref";
+      name = "vetur";
+      version = "0.35.0";
+      sha256 = "1l1w83yix8ya7si2g3w64mczh0m992c0cp2q0262qp3y0gspnm2j";
+    };
+  };
+  oderwat.indent-rainbow = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "oderwat";
+      name = "indent-rainbow";
+      version = "8.2.2";
+      sha256 = "1xxljwh66f21fzmhw8icrmxxmfww1s67kf5ja65a8qb1x1rhjjgf";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  pkief.material-icon-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "pkief";
+      name = "material-icon-theme";
+      version = "4.13.0";
+      sha256 = "0b5z08v34q10xlbjbb5sn3zdwq6bflhd96z3dqsiakywhrsxi0jm";
+    };
+  };
+  pkief.material-product-icons = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "pkief";
+      name = "material-product-icons";
+      version = "1.1.2";
+      sha256 = "1g2m75mzfd8rdv5r17wy61598vrhr55wh4y9vd8al5fpx55kiar8";
+    };
+  };
+  redhat.java = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "redhat";
+      name = "java";
+      version = "1.3.0";
+      sha256 = "1ybd52za6gaqdry9r9c189iahwicwbkmhl14diqc21mx3bylz633";
+    };
+    meta.license = [ lib.licenses.epl20 ];
+  };
+  redhat.vscode-yaml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "redhat";
+      name = "vscode-yaml";
+      version = "1.4.0";
+      sha256 = "19a7ii4zrwcqb331jx78h7qpz8a4ar1w77k7nw43mcczx9gkb7sa";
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
+  ritwickdey.liveserver = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "ritwickdey";
+      name = "liveserver";
+      version = "5.7.4";
+      sha256 = "18xggd12fq6yyfd5827c0a73j4mq8fd7npbv3ycdf9cr3gbgljby";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  roman.ayu-next = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "roman";
+      name = "ayu-next";
+      version = "1.2.9";
+      sha256 = "10kb9i86f6pl6q9aqjzdqf1kiwpagd6rskxg6spcm66iy6m6f1mg";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  rubbersheep.gi = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "rubbersheep";
+      name = "gi";
+      version = "0.2.11";
+      sha256 = "0j9k6wm959sziky7fh55awspzidxrrxsdbpz1d79s5lr5r19rs6j";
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
+    mktplcRef = {
+      publisher = "scalameta";
+      name = "metals";
+      version = "1.12.25";
+      sha256 = "0hvqkq0wggckglnirlix9wvbd76d2aa0qxzy8gcfc777agrzw4dw";
+    };
+    meta.license = [ lib.licenses.asl20 ];
+  };
+  serayuzgur.crates = buildVscodeMarketplaceExtension {
+    mktplcRef = {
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
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  shyykoserhiy.vscode-spotify = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "shyykoserhiy";
+      name = "vscode-spotify";
+      version = "3.2.1";
+      sha256 = "14d68rcnjx4a20r0ps9g2aycv5myyhks5lpfz0syr2rxr4kd1vh6";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  silvenon.mdx = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "silvenon";
+      name = "mdx";
+      version = "0.1.0";
+      sha256 = "1mzsqgv0zdlj886kh1yx1zr966yc8hqwmiqrb1532xbmgyy6adz3";
+    };
+  };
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
+    mktplcRef = {
+      publisher = "spywhere";
+      name = "guides";
+      version = "0.9.3";
+      sha256 = "1kvsj085w1xax6fg0kvsj1cizqh86i0pkzpwi0sbfvmcq21i6ghn";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  stephlin.vscode-tmux-keybinding = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "stephlin";
+      name = "vscode-tmux-keybinding";
+      version = "0.0.7";
+      sha256 = "01ma6f1sk4xmp92n3p4mqzm96arghd410r6av9a0hy7hi76b9d9j";
+    };
+  };
+  stkb.rewrap = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "stkb";
+      name = "rewrap";
+      version = "17.7.0";
+      sha256 = "1k3jd01zd6my1nnn3a05rw9vmcz0y1drx7mb6nyw315szifyzx6q";
+    };
+  };
+  streetsidesoftware.code-spell-checker = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "streetsidesoftware";
+      name = "code-spell-checker";
+      version = "2.1.7";
+      sha256 = "11lfc87h76bk2z8n9jrrnl4mfl4ajih1cnp1y53m4ay1h06dhj0b";
+    };
+  };
+  styled-components.vscode-styled-components = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "styled-components";
+      name = "vscode-styled-components";
+      version = "1.7.2";
+      sha256 = "184d3bjncrgkqf6d5n33xx7chlllwxwp5ysh6pw9mi0daky6fk22";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  svelte.svelte-vscode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "svelte";
+      name = "svelte-vscode";
+      version = "105.12.1";
+      sha256 = "0w2qpg5v0hxdb8v20lhbnn2mkrin2p02pia6hi3kxzxz5df7gghq";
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
+      version = "3.5.25";
+      sha256 = "14rxlbxqzz9sg1737lhddiy5ii0yr4q68lmknrgvx3any6m7n3lc";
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
+      version = "0.14.2";
+      sha256 = "17djwa2bnjfga21nvyz8wwmgnjllr4a7nvrsqvzm02hzlpwaskcl";
+    };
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
+      version = "0.18.8";
+      sha256 = "1r67rd8cxrf43z25f7wpp85jdmkpgki61kxp5r5dcpnrp51a3lvd";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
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
+    mktplcRef = {
+      publisher = "tuttieee";
+      name = "emacs-mcx";
+      version = "0.39.0";
+      sha256 = "09whzp8qhha3l67vamvhs0j76jy1c6mjhw1ccqwsllavhn3rbwig";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  tyriar.sort-lines = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "tyriar";
+      name = "sort-lines";
+      version = "1.9.1";
+      sha256 = "0dds99j6awdxb0ipm15g543a5b6f0hr00q9rz961n0zkyawgdlcb";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  usernamehw.errorlens = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "usernamehw";
+      name = "errorlens";
+      version = "3.4.1";
+      sha256 = "1mr8si7jglpjw8qzl4af1k7r68vz03fpal1dr8i0iy4ly26pz7bh";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  vadimcn.vscode-lldb = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vadimcn";
+      name = "vscode-lldb";
+      version = "1.6.10";
+      sha256 = "1q3d99l57spkln4cgwx28300d9711kc77mkyp4y968g3zyrmar88";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  valentjn.vscode-ltex = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "valentjn";
+      name = "vscode-ltex";
+      version = "13.1.0";
+      sha256 = "15qm97i9l65v3x0zxl1895ilazz2jk2wmizbj7kmds613jz7d46c";
+    };
+    meta.license = [ lib.licenses.mpl20 ];
+  };
+  viktorqvarfordt.vscode-pitch-black-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "viktorqvarfordt";
+      name = "vscode-pitch-black-theme";
+      version = "1.3.0";
+      sha256 = "124bnbr8x929gx0fiyqfgf6ym2qc7y1iqv03srd0qnwdqpyyd46l";
+    };
+  };
+  vincaslt.highlight-matching-tag = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vincaslt";
+      name = "highlight-matching-tag";
+      version = "0.10.1";
+      sha256 = "0b9jpwiyxax783gyr9zhx7sgrdl9wffq34fi7y67vd68q9183jw1";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  vscodevim.vim = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vscodevim";
+      name = "vim";
+      version = "1.22.2";
+      sha256 = "1d85dwlnfgn7d32ivza0bv1zf9bh36fx7gbi586dligkw202blkn";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  vspacecode.vspacecode = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vspacecode";
+      name = "vspacecode";
+      version = "0.10.7";
+      sha256 = "1m2fjnid355n5y6bj4x4k0hk9wkl00fac0xiwr6kr8dpw2jpf5qf";
+    };
+  };
+  vspacecode.whichkey = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "vspacecode";
+      name = "whichkey";
+      version = "0.11.3";
+      sha256 = "0zix87vl2rig8wn3f6f3n6zdi0c61za3lw7xgm28sjhwwb08wxiy";
+    };
+  };
+  wholroyd.jinja = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "wholroyd";
+      name = "jinja";
+      version = "0.0.8";
+      sha256 = "1ln9gly5bb7nvbziilnay4q448h9npdh7sd9xy277122h0qawkci";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  wix.vscode-import-cost = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "wix";
+      name = "vscode-import-cost";
+      version = "2.15.0";
+      sha256 = "0d3b6654cdck1syn74vmmd1jmgkrw5v4c4cyrhdxbhggkip732bc";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  xadillax.viml = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "xadillax";
+      name = "viml";
+      version = "1.0.1";
+      sha256 = "0zc0pi68f7lsir1jzzdr914w0ybzv9j2lwn8il7niglv2hygcdwv";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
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
+    mktplcRef = {
+      publisher = "yzhang";
+      name = "markdown-all-in-one";
+      version = "3.4.0";
+      sha256 = "0ihfrsg2sc8d441a2lkc453zbw1jcpadmmkbkaf42x9b9cipd5qb";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  zhuangtongfa.material-theme = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "zhuangtongfa";
+      name = "material-theme";
+      version = "3.13.20";
+      sha256 = "0jmw8f012mqzbaivz219l4k879sishjac5475fxi93j5gip3sa80";
+    };
+    meta.license = [ lib.licenses.mit ];
+  };
+  zxh404.vscode-proto3 = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      publisher = "zxh404";
+      name = "vscode-proto3";
+      version = "0.5.5";
+      sha256 = "08gjq2ww7pjr3ck9pyp5kdr0q6hxxjy3gg87aklplbc9bkfb0vqj";
+    };
+  };
+}
diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 3e5bf42dd958..5ecf30ccdb7e 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -28,2174 +28,7 @@ let
   # "${mktplcRef.publisher}.${mktplcRef.name}".
   #
   baseExtensions = self: lib.mapAttrs (_n: lib.recurseIntoAttrs)
-    {
-      _4ops.terraform = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "4ops";
-          name = "terraform";
-          version = "0.2.1";
-          sha256 = "196026a89pizj8p0hqdgkyllj2spx2qwpynsaqjq17s8v15vk5dg";
-        };
-        meta = {
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [ kamadorueda ];
-        };
-      };
-
-      a5huynh.vscode-ron = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-ron";
-          publisher = "a5huynh";
-          version = "0.9.0";
-          sha256 = "0d3p50mhqp550fmj662d3xklj14gvzvhszm2hlqvx4h28v222z97";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      alanz.vscode-hie-server = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-hie-server";
-          publisher = "alanz";
-          version = "0.0.27"; # see the note above
-          sha256 = "1mz0h5zd295i73hbji9ivla8hx02i4yhqcv6l4r23w3f07ql3i8h";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      alefragnani.project-manager = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "project-manager";
-          publisher = "alefragnani";
-          version = "12.1.0";
-          sha256 = "sha256-fYBKmWn9pJh2V0fGdqVrXj9zIl8oTrZcBycDaMOXL/8=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      alexdima.copy-relative-path = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "copy-relative-path";
-          publisher = "alexdima";
-          version = "0.0.2";
-          sha256 = "06g601n9d6wyyiz659w60phgm011gn9jj5fy0gf5wpi2bljk3vcn";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      alygin.vscode-tlaplus = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-tlaplus";
-          publisher = "alygin";
-          version = "1.5.4";
-          sha256 = "0mf98244z6wzb0vj6qdm3idgr2sr5086x7ss2khaxlrziif395dx";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      angular.ng-template = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "ng-template";
-          publisher = "Angular";
-          version = "12.2.0";
-          sha256 = "sha256-CChkWKiLi/OcOm268d45pNwiyrKhztqYsQvJV/9z+Ag=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/Angular.ng-template/changelog";
-          description = "Editor services for Angular templates";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Angular.ng-template";
-          homepage = "https://github.com/angular/vscode-ng-language-service";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      antfu = {
-        icons-carbon = buildVscodeMarketplaceExtension {
-          mktplcRef = {
-            name = "icons-carbon";
-            publisher = "antfu";
-            version = "0.2.2";
-            sha256 = "0mfap16la09mn0jhvy8s3dainrmjz64vra7d0d4fbcpgg420kv3f";
-          };
-          meta = with lib; {
-            license = licenses.mit;
-          };
-        };
-
-        slidev = buildVscodeMarketplaceExtension {
-          mktplcRef = {
-            publisher = "antfu";
-            name = "slidev";
-            version = "0.3.3";
-            sha256 = "0pqiwcvn5c8kwqlmz4ribwwra69gbiqvz41ig4fh29hkyh078rfk";
-          };
-          meta = with lib; {
-            license = licenses.mit;
-          };
-        };
-      };
-
-      antyos.openscad = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "openscad";
-          publisher = "Antyos";
-          version = "1.1.1";
-          sha256 = "1adcw9jj3npk3l6lnlfgji2l529c4s5xp9jl748r9naiy3w3dpjv";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/Antyos.openscad/changelog";
-          description = "OpenSCAD highlighting, snippets, and more for VSCode";
-          homepage = "https://github.com/Antyos/vscode-openscad";
-          license = licenses.gpl3;
-        };
-      };
-
-      apollographql.vscode-apollo = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-apollo";
-          publisher = "apollographql";
-          version = "1.19.9";
-          sha256 = "sha256-iJpzNKcuQrfq4Z0LXuadt6OKXelBbDQg/vuc7NJ2I5o=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/apollographql.vscode-apollo/changelog";
-          description = "Rich editor support for GraphQL client and server development that seamlessly integrates with the Apollo platform";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=apollographql.vscode-apollo";
-          homepage = "https://github.com/apollographql/vscode-graphql";
-          license = licenses.mit;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      arcticicestudio.nord-visual-studio-code = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nord-visual-studio-code";
-          publisher = "arcticicestudio";
-          version = "0.18.0";
-          sha256 = "sha256-Uo6peR+2ZNX6nwJ0Yar32Pe0rfBZ+f6ef1cYhUvVUbE=";
-        };
-        meta = with lib; {
-          description = "An arctic, north-bluish clean and elegant Visual Studio Code theme.";
-          downloadPage =
-            "https://marketplace.visualstudio.com/items?itemName=arcticicestudio.nord-visual-studio-code";
-          homepage = "https://github.com/arcticicestudio/nord-visual-studio-code";
-          license = licenses.mit;
-          maintainers = with maintainers; [ imgabe ];
-        };
-      };
-
-      Arjun.swagger-viewer = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "Arjun";
-          name = "swagger-viewer";
-          version = "3.1.2";
-          sha256 = "1cjvc99x1q5w3i2vnbxrsl5a1dr9gb3s6s9lnwn6mq5db6iz1nlm";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      arrterian.nix-env-selector = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nix-env-selector";
-          publisher = "arrterian";
-          version = "1.0.7";
-          sha256 = "0e76885c9dbb6dca4eac8a75866ec372b948cc64a3a3845327d7c3ef6ba42a57";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      asciidoctor.asciidoctor-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "asciidoctor-vscode";
-          publisher = "asciidoctor";
-          version = "2.8.9";
-          sha256 = "1xkxx5i3nhd0dzqhhdmx0li5jifsgfhv0p5h7xwsscz3gzgsdcyb";
-        };
-
-        postPatch = ''
-          substituteInPlace dist/src/text-parser.js \
-            --replace "get('asciidoctor_command', 'asciidoctor')" \
-                      "get('asciidoctor_command', '${asciidoctor}/bin/asciidoctor')"
-          substituteInPlace dist/src/commands/exportAsPDF.js \
-            --replace "get('asciidoctorpdf_command', 'asciidoctor-pdf')" \
-                      "get('asciidoctorpdf_command', '${asciidoctor}/bin/asciidoctor-pdf')"
-        '';
-
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      asvetliakov.vscode-neovim = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-neovim";
-          publisher = "asvetliakov";
-          version = "0.0.83";
-          sha256 = "1giybf12p0h0fm950w9bwvzdk77771zfkylrqs9h0lhbdzr92qbl";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-python.vscode-pylance = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-pylance";
-          publisher = "MS-python";
-          version = "2022.1.5";
-          sha256 = "1b5ihrac9xsq35a39vlq7krr1ffqpdjxdlhv9s056hs033kayazl";
-        };
-
-        buildInputs = [ nodePackages.pyright ];
-
-        meta = {
-          license = lib.licenses.unfree;
-        };
-      };
-
-      b4dm4n.vscode-nixpkgs-fmt = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nixpkgs-fmt";
-          publisher = "B4dM4n";
-          version = "0.0.1";
-          sha256 = "sha256-vz2kU36B1xkLci2QwLpl/SBEhfSWltIDJ1r7SorHcr8=";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties."nixpkgs-fmt.path".default = "${nixpkgs-fmt}/bin/nixpkgs-fmt"' package.json | sponge package.json
-        '';
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      baccata.scaladex-search = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "scaladex-search";
-          publisher = "baccata";
-          version = "0.2.0";
-          sha256 = "0xbikwlrascmn9nzyl4fxb2ql1dczd00ragp30a3yv8bax173bnz";
-        };
-        meta = {
-          license = lib.licenses.asl20;
-        };
-      };
-
-      bbenoist.nix = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Nix";
-          publisher = "bbenoist";
-          version = "1.0.1";
-          sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      benfradet.vscode-unison = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-unison";
-          publisher = "benfradet";
-          version = "0.3.0";
-          sha256 = "1x80s8l8djchg17553aiwaf4b49hf6awiayk49wyii0i26hlpjk1";
-        };
-        meta = with lib; {
-          license = licenses.asl20;
-        };
-      };
-
-      betterthantomorrow.calva = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "calva";
-          publisher = "betterthantomorrow";
-          version = "2.0.205";
-          sha256 = "sha256-umnG1uLB42fUNKjANaKcABjVmqbdOQakd/6TPsEpF9c";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration[0].properties."calva.clojureLspPath".default = "${clojure-lsp}/bin/clojure-lsp"' package.json | sponge package.json
-        '';
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      bodil.file-browser = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "file-browser";
-          publisher = "bodil";
-          version = "0.2.10";
-          sha256 = "sha256-RW4vm0Hum9AeN4Rq7MSJOIHnALU0L1tBLKjaRLA2hL8=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      bradlc.vscode-tailwindcss = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-tailwindcss";
-          publisher = "bradlc";
-          version = "0.6.13";
-          sha256 = "098vrm28b7jpzk0c2d0cgxvdw4jsswzf18cx1m9jwsm1j40fp5f4";
-        };
-        meta = with lib; {
-          license = licenses.mpl20;
-        };
-      };
-
-      brettm12345.nixfmt-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nixfmt-vscode";
-          publisher = "brettm12345";
-          version = "0.0.1";
-          sha256 = "07w35c69vk1l6vipnq3qfack36qcszqxn8j3v332bl0w6m02aa7k";
-        };
-        meta = with lib; {
-          license = licenses.mpl20;
-        };
-      };
-
-      bungcip.better-toml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "better-toml";
-          publisher = "bungcip";
-          version = "0.3.2";
-          sha256 = "sha256-g+LfgjAnSuSj/nSmlPdB0t29kqTmegZB5B1cYzP8kCI=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/bungcip.better-toml/changelog";
-          description = "Better TOML Language support";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=bungcip.better-toml";
-          homepage = "https://github.com/bungcip/better-toml/blob/master/README.md";
-          license = licenses.mit;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      chenglou92.rescript-vscode = callPackage ./rescript { };
-
-      christian-kohler.path-intellisense = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "path-intellisense";
-          publisher = "christian-kohler";
-          version = "2.6.1";
-          sha256 = "sha256-ol98g3pliBlyEQ+n7cR4O04J/0QB9U8+fvf+FC0j0Fc=";
-        };
-        meta = with lib; {
-          description = "Visual Studio Code plugin that autocompletes filenames";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=christian-kohler.path-intellisense";
-          homepage = "https://github.com/ChristianKohler/PathIntellisense";
-          license = licenses.mit;
-          maintainers = with maintainers; [ imgabe ];
-        };
-      };
-
-      cmschuetz12.wal = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "wal";
-          publisher = "cmschuetz12";
-          version = "0.1.0";
-          sha256 = "0q089jnzqzhjfnv0vlb5kf747s3mgz64r7q3zscl66zb2pz5q4zd";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      codezombiech.gitignore = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gitignore";
-          publisher = "codezombiech";
-          version = "0.7.0";
-          sha256 = "0fm4sxx1cb679vn4v85dw8dfp5x0p74m9p2b56gqkvdap0f2q351";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      coenraads.bracket-pair-colorizer = buildVscodeMarketplaceExtension {
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/CoenraadS.bracket-pair-colorizer/changelog";
-          description = "A customizable extension for colorizing matching brackets";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=CoenraadS.bracket-pair-colorizer";
-          homepage = "https://github.com/CoenraadS/BracketPair";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ];
-        };
-        mktplcRef = {
-          name = "bracket-pair-colorizer";
-          publisher = "CoenraadS";
-          version = "1.0.61";
-          sha256 = "0r3bfp8kvhf9zpbiil7acx7zain26grk133f0r0syxqgml12i652";
-        };
-      };
-
-      coenraads.bracket-pair-colorizer-2 = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "bracket-pair-colorizer-2";
-          publisher = "CoenraadS";
-          version = "0.2.2";
-          sha256 = "0zcbs7h801agfs2cggk1cz8m8j0i2ypmgznkgw17lcx3zisll9ad";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      coolbear.systemd-unit-file = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "coolbear";
-          name = "systemd-unit-file";
-          version = "1.0.6";
-          sha256 = "0sc0zsdnxi4wfdlmaqwb6k2qc21dgwx6ipvri36x7agk7m8m4736";
-        };
-        meta = {
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [ kamadorueda ];
-        };
-      };
-
-      cweijan.vscode-database-client2 = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-database-client2";
-          publisher = "cweijan";
-          version = "4.3.3";
-          sha256 = "06bj23y5rbpz0lw45p1sxssalgn19iqfqbijw2ym22grm0i9hcby";
-        };
-        meta = {
-          description = "Database Client For Visual Studio Code";
-          homepage = "https://marketplace.visualstudio.com/items?itemName=cweijan.vscode-mysql-client2";
-          license = lib.licenses.mit;
-        };
-      };
-
-      dbaeumer.vscode-eslint = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-eslint";
-          publisher = "dbaeumer";
-          version = "2.2.2";
-          sha256 = "sha256-llalyQXl+k/ugZq+Ti9mApHRqAGu6QyoMP51GtZnRJ4=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      davidanson.vscode-markdownlint = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-markdownlint";
-          publisher = "DavidAnson";
-          version = "0.46.0";
-          sha256 = "sha256-2FvE+6fnZPtR0At4NjLKSMCbPu8T7o8xtpvYiEjh7ck=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/DavidAnson.vscode-markdownlint/changelog";
-          description = "Markdown linting and style checking for Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=DavidAnson.vscode-markdownlint";
-          homepage = "https://github.com/DavidAnson/vscode-markdownlint";
-          license = licenses.mit;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      davidlday.languagetool-linter = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "languagetool-linter";
-          publisher = "davidlday";
-          version = "0.19.0";
-          sha256 = "sha256-crq6CTXpzwHJL8FPIBneAGjDgUUNdpBt6rIaMCr1F1U=";
-        };
-        meta = with lib; {
-          description = "LanguageTool integration for VS Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=davidlday.languagetool-linter";
-          homepage = "https://github.com/davidlday/vscode-languagetool-linter";
-          license = licenses.asl20;
-          maintainers = with maintainers; [ ebbertd ];
-        };
-      };
-
-      denoland.vscode-deno = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-deno";
-          publisher = "denoland";
-          version = "3.9.1";
-          sha256 = "sha256-OuGTjmJQFAWrYp7YnFpyo0NnnCcXYF8itYjGKMa3FCs=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/denoland.vscode-deno/changelog";
-          description = "A language server client for Deno";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=denoland.vscode-deno";
-          homepage = "https://github.com/denoland/vscode_deno";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      dhall.dhall-lang = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "dhall-lang";
-          publisher = "dhall";
-          version = "0.0.4";
-          sha256 = "0sa04srhqmngmw71slnrapi2xay0arj42j4gkan8i11n7bfi1xpf";
-        };
-        meta = { license = lib.licenses.mit; };
-      };
-
-      dhall.vscode-dhall-lsp-server = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-dhall-lsp-server";
-          publisher = "dhall";
-          version = "0.0.4";
-          sha256 = "1zin7s827bpf9yvzpxpr5n6mv0b5rhh3civsqzmj52mdq365d2js";
-        };
-        meta = { license = lib.licenses.mit; };
-      };
-
-      disneystreaming.smithy = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "disneystreaming";
-          name = "smithy";
-          version = "0.0.2";
-          sha256 = "0rdh7b5s7ynsyfrq1r1170g65q9vvvfl3qbfvbh1b38ndvj2f0yq";
-        };
-        meta = { license = lib.licenses.asl20; };
-      };
-
-      divyanshuagrawal.competitive-programming-helper = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "competitive-programming-helper";
-          publisher = "DivyanshuAgrawal";
-          version = "5.8.5";
-          sha256 = "25v2tdAX7fVl2B5nvOIKN9vP1G5rA0G67CiDQn9n9Uc=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/DivyanshuAgrawal.competitive-programming-helper/changelog";
-          description = "Makes judging, compiling, and downloading problems for competitve programming easy. Also supports auto-submit for a few sites.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=DivyanshuAgrawal.competitive-programming-helper";
-          homepage = "https://github.com/agrawal-d/cph";
-          license = licenses.gpl3;
-          maintainers = with maintainers; [ arcticlimer ];
-        };
-      };
-
-      donjayamanne.githistory = buildVscodeMarketplaceExtension {
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/donjayamanne.githistory/changelog";
-          description = "View git log, file history, compare branches or commits";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=donjayamanne.githistory";
-          homepage = "https://github.com/DonJayamanne/gitHistoryVSCode/";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ];
-        };
-        mktplcRef = {
-          name = "githistory";
-          publisher = "donjayamanne";
-          version = "0.6.14";
-          sha256 = "11x116hzqnhgbryp2kqpki1z5mlnwxb0ly9r1513m5vgbisrsn0i";
-        };
-      };
-
-      dotjoshjohnson.xml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "xml";
-          publisher = "dotjoshjohnson";
-          version = "2.5.1";
-          sha256 = "1v4x6yhzny1f8f4jzm4g7vqmqg5bqchyx4n25mkgvw2xp6yls037";
-        };
-        meta = {
-          description = "XML Tools";
-          homepage = "https://github.com/DotJoshJohnson/vscode-xml";
-          license = lib.licenses.mit;
-        };
-      };
-
-      dracula-theme.theme-dracula = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "theme-dracula";
-          publisher = "dracula-theme";
-          version = "2.22.3";
-          sha256 = "0wni9sriin54ci8rly2s68lkfx8rj1cys6mgcizvps9sam6377w6";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/dracula-theme.theme-dracula/changelog";
-          description = "Dark theme for many editors, shells, and more";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=dracula-theme.theme-dracula";
-          homepage = "https://draculatheme.com/";
-          license = licenses.mit;
-        };
-      };
-
-      eamodio.gitlens = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gitlens";
-          publisher = "eamodio";
-          version = "11.7.0";
-          sha256 = "0apjjlfdwljqih394ggz2d8m599pyyjrb0b4cfcz83601b7hk3x6";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/eamodio.gitlens/changelog";
-          description = "GitLens supercharges the Git capabilities built into Visual Studio Code.";
-          longDescription = ''
-            Supercharge the Git capabilities built into Visual Studio Code — Visualize code authorship at a glance via Git
-            blame annotations and code lens, seamlessly navigate and explore Git repositories, gain valuable insights via
-            powerful comparison commands, and so much more
-          '';
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens";
-          homepage = "https://gitlens.amod.io/";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      editorconfig.editorconfig = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "EditorConfig";
-          publisher = "EditorConfig";
-          version = "0.16.4";
-          sha256 = "0fa4h9hk1xq6j3zfxvf483sbb4bd17fjl5cdm3rll7z9kaigdqwg";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/EditorConfig.EditorConfig/changelog";
-          description = "EditorConfig Support for Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=EditorConfig.EditorConfig";
-          homepage = "https://github.com/editorconfig/editorconfig-vscode";
-          license = licenses.mit;
-          maintainers = with maintainers; [ dbirks ];
-        };
-      };
-
-      edonet.vscode-command-runner = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-command-runner";
-          publisher = "edonet";
-          version = "0.0.122";
-          sha256 = "1lvwvcs18azqhkzyvhf83ckfhfdgcqrw2gxb2myspqj59783hfpg";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      eg2.vscode-npm-script = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-npm-script";
-          publisher = "eg2";
-          version = "0.3.24";
-          sha256 = "sha256-XgdMLecyZQXsgQAUh8V4eFLKaUF4WVlgy9iIGNDnR/I=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      elmtooling.elm-ls-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "elm-ls-vscode";
-          publisher = "Elmtooling";
-          version = "2.4.0";
-          sha256 = "sha256-5hYlkx8hlwS8iWTlfupX8XjTLAY/KUi0bd3jf/tm92o=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/Elmtooling.elm-ls-vscode/changelog";
-          description = "Elm language server";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Elmtooling.elm-ls-vscode";
-          homepage = "https://github.com/elm-tooling/elm-language-client-vscode";
-          license = licenses.mit;
-          maintainers = with maintainers; [ mcwitt ];
-        };
-      };
-
-      emmanuelbeziat.vscode-great-icons = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-great-icons";
-          publisher = "emmanuelbeziat";
-          version = "2.1.79";
-          sha256 = "1cr1pxgxlfr643sfxbcr2xd53s1dnzcpacjj0ffkgizfda2psy78";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      esbenp.prettier-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "prettier-vscode";
-          publisher = "esbenp";
-          version = "9.2.0";
-          sha256 = "sha256-ROI312MPMUY1q6IV4qVCW8DD0MQPA/hVW7rfamo/IbI=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/esbenp.prettier-vscode/changelog";
-          description = "Code formatter using prettier";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode";
-          homepage = "https://github.com/prettier/prettier-vscode";
-          license = licenses.mit;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      ethansk.restore-terminals = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "restore-terminals";
-          publisher = "ethansk";
-          version = "1.1.6";
-          sha256 = "sha256-XCgxphXIJ/y85IR/qEQhGsbnqWFRWvbyIDchnVTUqMg=";
-        };
-      };
-
-      eugleo.magic-racket = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "magic-racket";
-          publisher = "evzen-wybitul";
-          version = "0.5.7";
-          sha256 = "sha256-34/H0WgM73yzuOGU2w6Ipq7KuEBuN1bykcLGuvzY3mU=";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties."magic-racket.general.racketPath".default = "${racket-minimal}/bin/racket"' package.json | sponge package.json
-        '';
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/evzen-wybitul.magic-racket/changelog";
-          description = "The best coding experience for Racket in VS Code ";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=evzen-wybitul.magic-racket";
-          homepage = "https://github.com/Eugleo/magic-racket";
-          license = licenses.agpl3Only;
-        };
-      };
-
-      faustinoaq.lex-flex-yacc-bison = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "lex-flex-yacc-bison";
-          publisher = "faustinoaq";
-          version = "0.0.3";
-          sha256 = "6254f52157dc796eae7bf135ac88c1c9cc19d884625331a1e634f9768722cc3d";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/faustinoaq.lex-flex-yacc-bison/changelog";
-          description = "Language support for Lex, Flex, Yacc and Bison.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=faustinoaq.lex-flex-yacc-bison";
-          homepage = "https://github.com/faustinoaq/vscode-lex-flex-yacc-bison";
-          license = licenses.mit;
-          maintainers = with maintainers; [ emilytrau ];
-        };
-      };
-
-      file-icons.file-icons = buildVscodeMarketplaceExtension {
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/file-icons.file-icons/changelog";
-          description = "File-specific icons in VSCode for improved visual grepping.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=file-icons.file-icons";
-          homepage = "https://github.com/file-icons/vscode";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ];
-        };
-        mktplcRef = {
-          name = "file-icons";
-          publisher = "file-icons";
-          version = "1.0.28";
-          sha256 = "1lyx0l42xhi2f3rdnjddc3mw7m913kjnchawi98i6vqsx3dv7091";
-        };
-      };
-
-      foam.foam-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "foam-vscode";
-          publisher = "foam";
-          version = "0.14.1";
-          sha256 = "sha256-w9xGkezS3A9z6sTk8WWgW7g8qYX6mJFfRV0lv5cu160=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/foam.foam-vscode/changelog";
-          description = "A personal knowledge management and sharing system for VSCode ";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=foam.foam-vscode";
-          homepage = "https://foambubble.github.io/";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "auto-close-tag";
-          publisher = "formulahendry";
-          version = "0.5.13";
-          sha256 = "0swyxhcibv6cl54gmfpnbz6bqidjzc77nx369wndhlq264idnwkw";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      formulahendry.auto-rename-tag = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "auto-rename-tag";
-          publisher = "formulahendry";
-          version = "0.1.9";
-          sha256 = "1xk8rzda16qgdxhq8bz6f8w09fd9044qczx1wfhszd6w3r4q9262";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      formulahendry.code-runner = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "code-runner";
-          publisher = "formulahendry";
-          version = "0.11.2";
-          sha256 = "0qwcxr6m1xwhqmdl4pccjgpikpq1hgi2hgrva5abn8ixa2510hcy";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      foxundermoon.shell-format = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "shell-format";
-          publisher = "foxundermoon";
-          version = "7.1.0";
-          sha256 = "09z72mdr5bfdcb67xyzlv7lb9vyjlc3k9ackj4jgixfk40c68cnj";
-        };
-        meta = with lib; {
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=foxundermoon.shell-format";
-          homepage = "https://github.com/foxundermoon/vs-shell-format";
-          license = licenses.mit;
-          maintainers = with maintainers; [ dbirks ];
-        };
-      };
-
-      freebroccolo.reasonml = buildVscodeMarketplaceExtension {
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/freebroccolo.reasonml/changelog";
-          description = "Reason support for Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=freebroccolo.reasonml";
-          homepage = "https://github.com/reasonml-editor/vscode-reasonml";
-          license = licenses.asl20;
-          maintainers = with maintainers; [ ];
-        };
-        mktplcRef = {
-          name = "reasonml";
-          publisher = "freebroccolo";
-          version = "1.0.38";
-          sha256 = "1nay6qs9vcxd85ra4bv93gg3aqg3r2wmcnqmcsy9n8pg1ds1vngd";
-        };
-      };
-
-      humao.rest-client = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "humao";
-          name = "rest-client";
-          version = "0.24.6";
-          sha256 = "196pm7gv0488bpv1lklh8hpwmdqc4yimz389gad6nsna368m4m43";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "jkillian";
-          name = "custom-local-formatters";
-          version = "0.0.4";
-          sha256 = "1pmqnc759fq86g2z3scx5xqpni9khcqi5z2kpl1kb7yygsv314gm";
-        };
-        meta = {
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [ kamadorueda ];
-        };
-      };
-
-      kamikillerto.vscode-colorize = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-            name = "vscode-colorize";
-            publisher = "kamikillerto";
-            version = "0.11.1";
-            sha256 = "1h82b1jz86k2qznprng5066afinkrd7j3738a56idqr3vvvqnbsm";
-        };
-        meta = {
-          license = lib.licenses.asl20;
-        };
-      };
-
-      github = {
-        copilot = buildVscodeMarketplaceExtension {
-          mktplcRef = {
-            publisher = "github";
-            name = "copilot";
-            version = "1.7.4812";
-            sha256 = "1yl7m90m38pv8nz4dwcszjsa1sf253459xln17mngmc8z9wd3d3a";
-          };
-          meta = { license = lib.licenses.unfree; };
-        };
-
-        github-vscode-theme = buildVscodeMarketplaceExtension {
-          mktplcRef = {
-            name = "github-vscode-theme";
-            publisher = "github";
-            version = "4.1.1";
-            sha256 = "14wz2b0bn1rnmpj28c0mivz2gacla2dgg8ncv7qfx9bsxhf95g68";
-          };
-          meta = with lib; {
-            description = "GitHub theme for VS Code";
-            downloadPage =
-              "https://marketplace.visualstudio.com/items?itemName=GitHub.github-vscode-theme";
-            homepage = "https://github.com/primer/github-vscode-theme";
-            license = licenses.mit;
-            maintainers = with maintainers; [ hugolgst ];
-          };
-        };
-
-        vscode-pull-request-github = buildVscodeMarketplaceExtension {
-          mktplcRef = {
-            name = "vscode-pull-request-github";
-            publisher = "github";
-            version = "0.35.2022010609";
-            sha256 = "06ryx8b605fd1q2zz8jps7j8r506qwym93x1ra1kc0h9g8a8r7sa";
-          };
-          meta = { license = lib.licenses.mit; };
-        };
-      };
-
-      golang.go = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Go";
-          publisher = "golang";
-          version = "0.25.1";
-          sha256 = "sha256-ZDUWN9lzDnR77W7xcMFQaaFl/6Lf/x1jgaBkwZPqGGw=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      graphql.vscode-graphql = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-graphql";
-          publisher = "GraphQL";
-          version = "0.3.50";
-          sha256 = "1yf6v2vsgmq86ysb6vxzbg2gh6vz03fsz0d0rhpvpghayrjlk5az";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      gruntfuggly.todo-tree = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "todo-tree";
-          publisher = "Gruntfuggly";
-          version = "0.0.215";
-          sha256 = "sha256-WK9J6TvmMCLoqeKWh5FVp1mNAXPWVmRvi/iFuLWMylM=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      haskell.haskell = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "haskell";
-          publisher = "haskell";
-          version = "1.8.0";
-          sha256 = "sha256-+k8XT2COe9Z8HvZvcrzfVuocRcxXBrVoNHDT/uKK7Hs=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      hashicorp.terraform = callPackage ./terraform { };
-
-      hookyqr.beautify = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "beautify";
-          publisher = "HookyQR";
-          version = "1.5.0";
-          sha256 = "1c0kfavdwgwham92xrh0gnyxkrl9qlkpv39l1yhrldn8vd10fj5i";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      ibm.output-colorizer = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "output-colorizer";
-          publisher = "IBM";
-          version = "0.1.2";
-          sha256 = "0i9kpnlk3naycc7k8gmcxas3s06d67wxr3nnyv5hxmsnsx5sfvb7";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      iciclesoft.workspacesort = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "workspacesort";
-          publisher = "iciclesoft";
-          version = "1.6.0";
-          sha256 = "1pbk8kflywll6lqhmffz9yjf01dn8xq8sk6rglnfn2kl2ildfhh6";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/iciclesoft.workspacesort/changelog";
-          description = "Sort workspace-folders alphabetically rather than in chronological order";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=iciclesoft.workspacesort";
-          homepage = "https://github.com/iciclesoft/workspacesort-for-VSCode";
-          license = licenses.mit;
-          maintainers = with maintainers; [ dbirks ];
-        };
-      };
-
-      ionide.ionide-fsharp = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Ionide-fsharp";
-          publisher = "Ionide";
-          version = "5.10.1";
-          sha256 = "sha256-LkWWgyh4khPyUgekVeO8ZzPK+1gTrS8d9Yz6/kHomr8=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/Ionide.Ionide-fsharp/changelog";
-          description = "Enhanced F# Language Features for Visual Studio Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Ionide.Ionide-fsharp";
-          homepage = "https://ionide.io";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      elixir-lsp.vscode-elixir-ls = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "elixir-ls";
-          publisher = "JakeBecker";
-          version = "0.8.0";
-          sha256 = "sha256-VD1g4DJfA0vDJ0cyHFDEtCEqQo0nXfPC5vknEU91cPk=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      influxdata.flux = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "influxdata";
-          name = "flux";
-          version = "0.6.13";
-          sha256 = "0myl7rppzcz7hxy9zjs81vs9p66lnbfcrdr6s5qb4i6929gmywfy";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      jakebecker.elixir-ls = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "elixir-ls";
-          publisher = "JakeBecker";
-          version = "0.9.0";
-          sha256 = "sha256-KNfZOrVxK3/rClHPcIyPgE9CRtjkI7NLY0xZ9W+X6OM=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/JakeBecker.elixir-ls/changelog";
-          description = "Elixir support with debugger, autocomplete, and more. Powered by ElixirLS.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=JakeBecker.elixir-ls";
-          homepage = "https://github.com/elixir-lsp/elixir-ls";
-          license = licenses.mit;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      james-yu.latex-workshop = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "latex-workshop";
-          publisher = "James-Yu";
-          version = "8.2.0";
-          sha256 = "1ai16aam4v5jzhxgms589q0l24kyk1a9in6z4i7g05b3sahyxab2";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      jdinhlife.gruvbox = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gruvbox";
-          publisher = "jdinhlife";
-          version = "1.5.1";
-          sha256 = "sha256-0ghB0E+Wa9W2bNFFiH2Q3pUJ9HV5+JfKohX4cRyevC8=";
-        };
-        meta = with lib; {
-          description = "Gruvbox Theme";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=jdinhlife.gruvbox";
-          homepage = "https://github.com/jdinhify/vscode-theme-gruvbox";
-          license = licenses.mit;
-          maintainers = with maintainers; [ imgabe ];
-        };
-      };
-
-      jnoortheen.nix-ide = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nix-ide";
-          publisher = "jnoortheen";
-          version = "0.1.19";
-          sha256 = "1ms96ij6z4bysdhqgdaxx2znvczyhzx57iifbqws50m1c3m7pkx7";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/jnoortheen.nix-ide/changelog";
-          description = "Nix language support with formatting and error report";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=jnoortheen.nix-ide";
-          homepage = "https://github.com/jnoortheen/vscode-nix-ide";
-          license = licenses.mit;
-          maintainers = with maintainers; [ SuperSandro2000 ];
-        };
-      };
-
-      jock.svg = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "svg";
-          publisher = "jock";
-          version = "1.4.15";
-          sha256 = "0a5w6qxvsdzcmgc0yfiagpmz25y90pmzgrxz9899na5qy3pjcbmz";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      johnpapa.vscode-peacock = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-peacock";
-          publisher = "johnpapa";
-          version = "4.0.0";
-          sha256 = "1i65w70f0kikah1cx7m0bji6qd800jabfci0xisdqxyzaksg7ysz";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      jpoissonnier.vscode-styled-components = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-styled-components";
-          publisher = "jpoissonnier";
-          version = "1.4.1";
-          sha256 = "sha256-ojbeuYBCS+DjF5R0aLuBImzoSOb8mXw1s0Uh0CzggzE=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      justusadam.language-haskell = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "language-haskell";
-          publisher = "justusadam";
-          version = "3.4.0";
-          sha256 = "0ab7m5jzxakjxaiwmg0jcck53vnn183589bbxh3iiylkpicrv67y";
-        };
-        meta = {
-          license = lib.licenses.bsd3;
-        };
-      };
-
-      kahole.magit = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "magit";
-          publisher = "kahole";
-          version = "0.6.18";
-          sha256 = "0sqzz5bbqqg60aypvwxcqnxrr72gmwfj9sv0amgkyaf60zg5sf7w";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      kamadorueda.alejandra = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "alejandra";
-          publisher = "kamadorueda";
-          version = "1.0.0";
-          sha256 = "sha256-COlEjKhm8tK5XfOjrpVUDQ7x3JaOLiYoZ4MdwTL8ktk=";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-
-          jq -e '
-            .contributes.configuration.properties."alejandra.program".default =
-              "${alejandra}/bin/alejandra" |
-            .contributes.configurationDefaults."alejandra.program" =
-              "${alejandra}/bin/alejandra"
-          ' \
-          < package.json \
-          | sponge package.json
-        '';
-        meta = with lib; {
-          description = "The Uncompromising Nix Code Formatter";
-          homepage = "https://github.com/kamadorueda/alejandra";
-          license = licenses.unlicense;
-          maintainers = with maintainers; [ kamadorueda ];
-        };
-      };
-
-      kubukoz.nickel-syntax = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "nickel-syntax";
-          publisher = "kubukoz";
-          version = "0.0.1";
-          sha256 = "010zn58j9kdb2jpxmlfyyyais51pwn7v2c5cfi4051ayd02b9n3s";
-        };
-        meta = {
-          license = lib.licenses.asl20;
-        };
-      };
-
-      llvm-vs-code-extensions.vscode-clangd = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-clangd";
-          publisher = "llvm-vs-code-extensions";
-          version = "0.1.13";
-          sha256 = "/MpwbM+obcD3uqk8hnDrnbEK9Jot4fMe4sNzLt6mVGI=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      lokalise.i18n-ally = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "i18n-ally";
-          publisher = "Lokalise";
-          version = "2.7.1";
-          sha256 = "sha256-nHBYRSiPQ5ucWPr9VCUgMrosloLnVj40Fh+CEBvWONE=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mads-hartmann.bash-ide-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "mads-hartmann";
-          name = "bash-ide-vscode";
-          version = "1.11.0";
-          sha256 = "1hq41fy2v1grjrw77mbs9k6ps6gncwlydm03ipawjnsinxc9rdkp";
-        };
-        meta = {
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [ kamadorueda ];
-        };
-      };
-
-      mhutchie.git-graph = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "git-graph";
-          publisher = "mhutchie";
-          version = "1.30.0";
-          sha256 = "sha256-sHeaMMr5hmQ0kAFZxxMiRk6f0mfjkg2XMnA4Gf+DHwA=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mikestead.dotenv = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "dotenv";
-          publisher = "mikestead";
-          version = "1.0.1";
-          sha256 = "sha256-dieCzNOIcZiTGu4Mv5zYlG7jLhaEsJR05qbzzzQ7RWc=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mishkinf.goto-next-previous-member = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "goto-next-previous-member";
-          publisher = "mishkinf";
-          version = "0.0.6";
-          sha256 = "07rpnbkb51835gflf4fpr0v7fhj8hgbhsgcz2wpag8wdzdxc3025";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "one-dark-theme";
-          publisher = "mskelton";
-          version = "1.7.2";
-          sha256 = "1ks6z8wsxmlfhiwa51f7d6digvw11dlxc7mja3hankgxcf5dyj31";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mechatroner.rainbow-csv = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "rainbow-csv";
-          publisher = "mechatroner";
-          version = "2.0.0";
-          sha256 = "0wjlp6lah9jb0646sbi6x305idfgydb6a51pgw4wdnni02gipbrs";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-docker";
-          publisher = "ms-azuretools";
-          version = "1.19.0";
-          sha256 = "sha256-buIAbsyKUvX3blO1AbCq/tJ1KAcqaFpciqQovmOZ5GE=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-ceintl = callPackage ./language-packs.nix {}; # non-English language packs
-
-      ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp { };
-
-      ms-kubernetes-tools.vscode-kubernetes-tools = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-kubernetes-tools";
-          publisher = "ms-kubernetes-tools";
-          version = "1.3.4";
-          sha256 = "0ial5ljgm0m35wh5gy4kpr0v7053wi52cv57ad4vcbxc9z00hxrd";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-vscode.cpptools = callPackage ./cpptools { };
-
-      ms-vscode-remote.remote-ssh = callPackage ./remote-ssh { };
-
-      ms-vscode.theme-tomorrowkit = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "Theme-TomorrowKit";
-          publisher = "ms-vscode";
-          version = "0.1.4";
-          sha256 = "sha256-qakwJWak+IrIeeVcMDWV/fLPx5M8LQGCyhVt4TS/Lmc=";
-        };
-        meta = with lib; {
-          description = "Additional Tomorrow and Tomorrow Night themes for VS Code. Based on the TextMate themes.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-vscode.Theme-TomorrowKit";
-          homepage = "https://github.com/microsoft/vscode-themes";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      ms-pyright.pyright = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "pyright";
-          publisher = "ms-pyright";
-          version = "1.1.222";
-          sha256 = "sha256-QMX/SawDEnG1xVrug8mvN7EvRrRDkJffcXBUFpQi1XE=";
-        };
-        meta = with lib; {
-          description = "VS Code static type checking for Python";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-pyright.pyright";
-          homepage = "https://github.com/Microsoft/pyright#readme";
-          changelog = "https://marketplace.visualstudio.com/items/ms-pyright.pyright/changelog";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      ms-python.python = callPackage ./python {
-        extractNuGet = callPackage ./python/extract-nuget.nix { };
-      };
-
-      msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "debugger-for-chrome";
-          publisher = "msjsdiag";
-          version = "4.12.11";
-          sha256 = "sha256-9i3TgCFThnFF5ccwzS4ATj5c2Xoe/4tDFGv75jJxeQ4=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-toolsai.jupyter = callPackage ./ms-toolsai-jupyter {};
-
-      ms-toolsai.jupyter-renderers = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "jupyter-renderers";
-          publisher = "ms-toolsai";
-          version = "1.0.4";
-          sha256 = "sha256-aKWu0Gp0f28DCv2akF/G8UDaGfTN410CcH8CAmW7mgU=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-vscode.anycode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "anycode";
-          publisher = "ms-vscode";
-          version = "0.0.57";
-          sha256 = "sha256-XwL7I+vwZJ6zx5IDZdfOUbq6M9IH/gi7MBe92cG1kDs=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      mvllow.rose-pine = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "mvllow";
-          name = "rose-pine";
-          version = "1.3.6";
-          sha256 = "sha256-pKrwiA/ZArBfumT0VTauhINSDEbABWgBBzTZEE07wzk=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      naumovs.color-highlight = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "color-highlight";
-          publisher = "naumovs";
-          version = "2.5.0";
-          sha256 = "sha256-dYMDV84LEGXUjt/fbsSy3BVM5SsBHcPaDDll8KjPIWY=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/naumovs.color-highlight/changelog";
-          description = "Highlight web colors in your editor";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=naumovs.color-highlight";
-          homepage = "https://github.com/enyancc/vscode-ext-color-highlight";
-          license = licenses.gpl3Only;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      octref.vetur = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vetur";
-          publisher = "octref";
-          version = "0.34.1";
-          sha256 = "09w3bik1mxs7qac67wgrc58vl98ham3syrn2anycpwd7135wlpby";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      oderwat.indent-rainbow = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "indent-rainbow";
-          publisher = "oderwat";
-          version = "8.2.2";
-          sha256 = "sha256-7kkJc+hhYaSKUbK4eYwOnLvae80sIg7rd0E4YyCXtPc=";
-        };
-        meta = with lib; {
-          description = "Makes indentation easier to read";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=oderwat.indent-rainbow";
-          homepage = "https://github.com/oderwat/vscode-indent-rainbow";
-          license = licenses.mit;
-          maintainers = with maintainers; [ imgabe ];
-        };
-      };
-
-      redhat.java = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "java";
-          publisher = "redhat";
-          version = "1.2.0";
-          sha256 = "sha256-YmR3FWhPZSU2gE6NIVoA1HZBzaYaTNYFXC/uNwbDEdQ=";
-        };
-        buildInputs = [ jdk ];
-        meta = {
-          license = lib.licenses.epl20;
-          broken = lib.versionOlder jdk.version "11";
-        };
-      };
-
-      redhat.vscode-yaml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-yaml";
-          publisher = "redhat";
-          version = "1.3.0";
-          sha256 = "sha256-Tz6bLcBUATn8cYIzGoLJwgaJZGbBVr1CISmJHz+iM60=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      rioj7.commandOnAllFiles = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "commandOnAllFiles";
-          publisher = "rioj7";
-          version = "0.3.0";
-          sha256 = "sha256-tNFHrgFJ22YGQgkYw+0l4G6OtlUYVn9brJPLnsvSwRE=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      rubymaniac.vscode-paste-and-indent = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-paste-and-indent";
-          publisher = "Rubymaniac";
-          version = "0.0.8";
-          sha256 = "0fqwcvwq37ndms6vky8jjv0zliy6fpfkh8d9raq8hkinfxq6klgl";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      matklad.rust-analyzer = callPackage ./rust-analyzer { };
-
-      ocamllabs.ocaml-platform = buildVscodeMarketplaceExtension {
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/ocamllabs.ocaml-platform/changelog";
-          description = "Official OCaml Support from OCamlLabs";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=ocamllabs.ocaml-platform";
-          homepage = "https://github.com/ocamllabs/vscode-ocaml-platform";
-          license = licenses.isc;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-        mktplcRef = {
-          name = "ocaml-platform";
-          publisher = "ocamllabs";
-          version = "1.8.4";
-          sha256 = "sha256-T1eYAuYMv4B7rdECxYzNfIpydjzCDjeo7gmb1uhr6VM=";
-        };
-      };
-
-      pkief.material-icon-theme = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "material-icon-theme";
-          publisher = "PKief";
-          version = "4.12.1";
-          sha256 = "sha256-pmWnnZrdk6zb8YFG5ESgK4k875hgeseWyzkA9YUjg7A=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      pkief.material-product-icons = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "material-product-icons";
-          publisher = "PKief";
-          version = "1.1.1";
-          sha256 = "a0bd0eff67793828768135fd839f28db0949da9a310db312beb0781f2164fd47";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ritwickdey.liveserver = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "liveserver";
-          publisher = "ritwickdey";
-          version = "5.6.1";
-          sha256 = "sha256-QPMZMttYV+dQfWTniA7nko7kXukqU9g6Wj5YDYfL6hw=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      roman.ayu-next = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "ayu-next";
-          publisher = "roman";
-          version = "1.2.9";
-          sha256 = "sha256-rwZnqvHRmMquNq9PnU176vI4g8PtS6wSNvQaZ1BMa4I=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      rubbersheep.gi = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "gi";
-          publisher = "rubbersheep";
-          version = "0.2.11";
-          sha256 = "0j9k6wm959sziky7fh55awspzidxrrxsdbpz1d79s5lr5r19rs6j";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ryu1kn.partial-diff = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "partial-diff";
-          publisher = "ryu1kn";
-          version = "1.4.3";
-          sha256 = "0x3lkvna4dagr7s99yykji3x517cxk5kp7ydmqa6jb4bzzsv1s6h";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      scala-lang.scala = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "scala";
-          publisher = "scala-lang";
-          version = "0.5.5";
-          sha256 = "1gqgamm97sq09za8iyb06jf7hpqa2mlkycbx6zpqwvlwd3a92qr1";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      scalameta.metals = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "metals";
-          publisher = "scalameta";
-          version = "1.12.18";
-          sha256 = "104h3qfdn0y4138g3mdw1209qqh3mj3jsdsbzpnw2plk1cmr3nx5";
-        };
-        meta = {
-          license = lib.licenses.asl20;
-        };
-      };
-
-      serayuzgur.crates = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "crates";
-          publisher = "serayuzgur";
-          version = "0.5.10";
-          sha256 = "1dbhd6xbawbnf9p090lpmn8i5gg1f7y8xk2whc9zhg4432kdv3vd";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      shardulm94.trailing-spaces = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "shardulm94";
-          name = "trailing-spaces";
-          version = "0.3.1";
-          sha256 = "0h30zmg5rq7cv7kjdr5yzqkkc1bs20d72yz9rjqag32gwf46s8b8";
-        };
-        meta = {
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [ kamadorueda ];
-        };
-      };
-
-      shyykoserhiy.vscode-spotify = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-spotify";
-          publisher = "shyykoserhiy";
-          version = "3.2.1";
-          sha256 = "14d68rcnjx4a20r0ps9g2aycv5myyhks5lpfz0syr2rxr4kd1vh6";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      silvenon.mdx = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "mdx";
-          publisher = "silvenon";
-          version = "0.1.0";
-          sha256 = "1mzsqgv0zdlj886kh1yx1zr966yc8hqwmiqrb1532xbmgyy6adz3";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      skyapps.fish-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "fish-vscode";
-          publisher = "skyapps";
-          version = "0.2.1";
-          sha256 = "0y1ivymn81ranmir25zk83kdjpjwcqpnc9r3jwfykjd9x0jib2hl";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      slevesque.vscode-multiclip = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-multiclip";
-          publisher = "slevesque";
-          version = "0.1.5";
-          sha256 = "1cg8dqj7f10fj9i0g6mi3jbyk61rs6rvg9aq28575rr52yfjc9f9";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      spywhere.guides = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "guides";
-          publisher = "spywhere";
-          version = "0.9.3";
-          sha256 = "1kvsj085w1xax6fg0kvsj1cizqh86i0pkzpwi0sbfvmcq21i6ghn";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      stephlin.vscode-tmux-keybinding = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-tmux-keybinding";
-          publisher = "stephlin";
-          version = "0.0.6";
-          sha256 = "0mph2nval1ddmv9hpl51fdvmagzkqsn8ljwqsfha2130bb7la0d9";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/stephlin.vscode-tmux-keybinding/changelog";
-          description = "A simple extension for tmux behavior in vscode terminal.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=stephlin.vscode-tmux-keybinding";
-          homepage = "https://github.com/StephLin/vscode-tmux-keybinding";
-          license = licenses.mit;
-          maintainers = with maintainers; [ dbirks ];
-        };
-      };
-
-      stkb.rewrap = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "stkb";
-          name = "rewrap";
-          version = "1.16.1";
-          sha256 = "sha256-OTPNbwoQmKd73g8IwLKMIbe6c7E2jKNkzwuBU/f8dmY=";
-        };
-        meta = with lib; {
-          changelog = "https://github.com/stkb/Rewrap/blob/master/CHANGELOG.md";
-          description = "Hard word wrapping for comments and other text at a given column.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=stkb.rewrap";
-          homepage = "https://github.com/stkb/Rewrap#readme";
-          license = licenses.asl20;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      streetsidesoftware.code-spell-checker = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "code-spell-checker";
-          publisher = "streetsidesoftware";
-          version = "2.1.5";
-          sha256 = "sha256-nIR3PtbtnSbAU0rS+qVtPsj++Dbfp/k86dWkx4xYcno=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker/changelog";
-          description = "Spelling checker for source code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=streetsidesoftware.code-spell-checker";
-          homepage = "https://streetsidesoftware.github.io/vscode-spell-checker";
-          license = licenses.gpl3Only;
-          maintainers = with maintainers; [ datafoo ];
-        };
-      };
-
-      svelte.svelte-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "svelte-vscode";
-          publisher = "svelte";
-          version = "105.3.0";
-          sha256 = "11plqsj3c4dv0xg2d76pxrcn382qr9wbh1lhln2x8mzv840icvwr";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      svsool.markdown-memo = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "markdown-memo";
-          publisher = "svsool";
-          version = "0.3.18";
-          sha256 = "sha256-ypYqVH1ViJE7+mAJnxmpvUSmiImOo7rE7m+ijTEpmwg=";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/svsool.markdown-memo/changelog";
-          description = "Markdown knowledge base with bidirectional [[link]]s built on top of VSCode";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=svsool.markdown-memo";
-          homepage = "https://github.com/svsool/vscode-memo";
-          license = licenses.mit;
-          maintainers = with maintainers; [ ratsclub ];
-        };
-      };
-
-      tabnine.tabnine-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "tabnine-vscode";
-          publisher = "tabnine";
-          version = "3.4.27";
-          sha256 = "sha256-Xg/N59a38OKEWb/4anysslensUoj9ENcuobkyByFDxE=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      takayama.vscode-qq = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "takayama";
-          name = "vscode-qq";
-          version = "1.4.0";
-          sha256 = "sha256-DYjNWSKOrDYvdiV7G24uKz6w4ggeYUMkQIiOGZAbMSI=";
-        };
-        meta = {
-          license = lib.licenses.mpl20;
-        };
-      };
-
-      tamasfe.even-better-toml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "even-better-toml";
-          publisher = "tamasfe";
-          version = "0.14.2";
-          sha256 = "17djwa2bnjfga21nvyz8wwmgnjllr4a7nvrsqvzm02hzlpwaskcl";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      tiehuis.zig = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "zig";
-          publisher = "tiehuis";
-          version = "0.2.5";
-          sha256 = "sha256-P8Sep0OtdchTfnudxFNvIK+SW++TyibGVI9zd+B5tu4=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-
-      timonwong.shellcheck = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "shellcheck";
-          publisher = "timonwong";
-          version = "0.18.4";
-          sha256 = "00cii58md6v028h0xfvbdjvg3r44451mi0lfmjwiwif5xcw3wnlx";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
-        '';
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      tobiasalthoff.atom-material-theme = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "atom-material-theme";
-          publisher = "tobiasalthoff";
-          version = "1.10.7";
-          sha256 = "sha256-t5CKrDEbDCuo28wN+hiWrvkt3C9vQAPfV/nd3QBGQ/s=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      tomoki1207.pdf = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "pdf";
-          publisher = "tomoki1207";
-          version = "1.2.0";
-          sha256 = "1bcj546bp0w4yndd0qxwr8grhiwjd1jvf33jgmpm0j96y34vcszz";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      tuttieee.emacs-mcx = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "emacs-mcx";
-          publisher = "tuttieee";
-          version = "0.37.1";
-          sha256 = "19969qb6ink70km4wawh4w238igdm6npwskyr3hx38qgf69nd748";
-        };
-        meta = {
-          changelog = "https://github.com/whitphx/vscode-emacs-mcx/blob/main/CHANGELOG.md";
-          description = "Awesome Emacs Keymap - VSCode emacs keybinding with multi cursor support";
-          homepage = "https://github.com/whitphx/vscode-emacs-mcx";
-          license = lib.licenses.mit;
-        };
-      };
-
-      tyriar.sort-lines = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "sort-lines";
-          publisher = "Tyriar";
-          version = "1.9.1";
-          sha256 = "0dds99j6awdxb0ipm15g543a5b6f0hr00q9rz961n0zkyawgdlcb";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      usernamehw.errorlens = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "errorlens";
-          publisher = "usernamehw";
-          version = "3.4.1";
-          sha256 = "1mr8si7jglpjw8qzl4af1k7r68vz03fpal1dr8i0iy4ly26pz7bh";
-        };
-        meta = with lib; {
-          changelog = "https://marketplace.visualstudio.com/items/usernamehw.errorlens/changelog";
-          description = "Improve highlighting of errors, warnings and other language diagnostics.";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=usernamehw.errorlens";
-          homepage = "https://github.com/usernamehw/vscode-error-lens";
-          license = licenses.mit;
-          maintainers = with maintainers; [ imgabe ];
-        };
-      };
-
-      vadimcn.vscode-lldb = callPackage ./vscode-lldb { };
-
-      valentjn.vscode-ltex = vscode-utils.buildVscodeMarketplaceExtension rec {
-        mktplcRef = {
-          name = "vscode-ltex";
-          publisher = "valentjn";
-          version = "13.1.0";
-        };
-
-        vsix = fetchurl {
-           name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
-           url = "https://github.com/valentjn/vscode-ltex/releases/download/${mktplcRef.version}/vscode-ltex-${mktplcRef.version}-offline-linux-x64.vsix";
-           sha256 = "1nlrijjwc35n1xgb5lgnr4yvlgfcxd0vdj93ip8lv2xi8x1ni5f6";
-        };
-
-        nativeBuildInputs = [ jq moreutils ];
-
-        buildInputs = [ jdk ];
-
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties."ltex.java.path".default = "${jdk}"' package.json | sponge package.json
-        '';
-
-        meta = with lib; {
-          license = licenses.mpl20;
-          maintainers = [ maintainers._0xbe7a ];
-        };
-      };
-
-      viktorqvarfordt.vscode-pitch-black-theme = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-pitch-black-theme";
-          publisher = "ViktorQvarfordt";
-          version = "1.2.4";
-          sha256 = "sha256-HTXToZv0WWFjuQiofEJuaZNSDTmCUcZ0B3KOn+CVALw=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-
-      vincaslt.highlight-matching-tag = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "highlight-matching-tag";
-          publisher = "vincaslt";
-          version = "0.10.1";
-          sha256 = "0b9jpwiyxax783gyr9zhx7sgrdl9wffq34fi7y67vd68q9183jw1";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
-
-      vscodevim.vim = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vim";
-          publisher = "vscodevim";
-          version = "1.21.5";
-          sha256 = "1v1xs1wcigisr6xip31i02cfryxrb157sla34y59pwlnhc5x1gny";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      vspacecode.vspacecode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vspacecode";
-          publisher = "VSpaceCode";
-          version = "0.10.1";
-          sha256 = "sha256-H7SCC/ZhDswMQjLX+qpQa6A1N83MobJRPC4pyIbZ1kA=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      vspacecode.whichkey = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "whichkey";
-          publisher = "VSpaceCode";
-          version = "0.9.2";
-          sha256 = "sha256-f+t2d8iWW88OYzuYFxzQPnmFMgx/DELBywYhA8A/0EU=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      wix.vscode-import-cost = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-import-cost";
-          publisher = "wix";
-          version = "2.15.0";
-          sha256 = "0d3b6654cdck1syn74vmmd1jmgkrw5v4c4cyrhdxbhggkip732bc";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      xadillax.viml = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "viml";
-          publisher = "xadillax";
-          version = "1.0.1";
-          sha256 = "sha256-mzf2PBSbvmgPjchyKmTaf3nASUi5/S9Djpoeh0y8gH0=";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-        };
-      };
-
-      xaver.clang-format = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "clang-format";
-          publisher = "xaver";
-          version = "1.9.0";
-          sha256 = "abd0ef9176eff864f278c548c944032b8f4d8ec97d9ac6e7383d60c92e258c2f";
-        };
-        meta = with lib; {
-          license = licenses.mit;
-          maintainers = [ maintainers.zeratax ];
-        };
-      };
-
-      xyz.local-history = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "local-history";
-          publisher = "xyz";
-          version = "1.8.1";
-          sha256 = "1mfmnbdv76nvwg4xs3rgsqbxk8hw9zr1b61har9c3pbk9r4cay7v";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      yzhang.markdown-all-in-one = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "markdown-all-in-one";
-          publisher = "yzhang";
-          version = "3.4.0";
-          sha256 = "0ihfrsg2sc8d441a2lkc453zbw1jcpadmmkbkaf42x9b9cipd5qb";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      zhuangtongfa.material-theme = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "material-theme";
-          publisher = "zhuangtongfa";
-          version = "3.13.17";
-          sha256 = "100riqnvc2j315i1lvnwxmgga17s369xxvds5skgnk2yi2xnm2g9";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      llvm-org.lldb-vscode = llvmPackages_8.lldb;
-
-      WakaTime.vscode-wakatime = callPackage ./wakatime { };
-
-      wholroyd.jinja = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "jinja";
-          publisher = "wholroyd";
-          version = "0.0.8";
-          sha256 = "1ln9gly5bb7nvbziilnay4q448h9npdh7sd9xy277122h0qawkci";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
-      zxh404.vscode-proto3 = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "vscode-proto3";
-          publisher = "zxh404";
-          version = "0.5.4";
-          sha256 = "08dfl5h1k6s542qw5qx2czm1wb37ck9w2vpjz44kp2az352nmksb";
-        };
-        nativeBuildInputs = [ jq moreutils ];
-        postInstall = ''
-          cd "$out/$installPrefix"
-          jq '.contributes.configuration.properties.protoc.properties.path.default = "${protobuf}/bin/protoc"' package.json | sponge package.json
-        '';
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-    };
+    (callPackage ./_maintainers/generated.nix { inherit buildVscodeMarketplaceExtension; });
 
   aliases = self: super: {
     # aliases
