From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] More extensions
Date: Sat, 19 Feb 2022 23:46:55 +0000
Message-ID: <160978.patch.66201435d2a9@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978/commits/66201435d2a94c9afc7e6b79ace68ae75c21b06e
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/extension-names.txt     |  30 ++
 .../editors/vscode/extensions/generate.scala  |   3 +-
 .../editors/vscode/extensions/generated.nix   | 330 ++++++++----------
 .../editors/vscode/extensions/overrides.nix   | 101 ++++++
 4 files changed, 281 insertions(+), 183 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/extension-names.txt b/pkgs/applications/editors/vscode/extensions/extension-names.txt
index fdaa2f748574..f030e2bb0bd3 100644
--- a/pkgs/applications/editors/vscode/extensions/extension-names.txt
+++ b/pkgs/applications/editors/vscode/extensions/extension-names.txt
@@ -99,3 +99,33 @@ attilabuti.brainfuck-syntax
 #johnpapa.vscode-peacock
 #styled-components.vscode-styled-components
 #justusadam.language-haskell
+
+kahole.magit
+kamadorueda.alejandra
+kddejong.vscode-cfn-lint
+kubukoz.nickel-syntax
+llvm-vs-code-extensions.vscode-clangd
+lokalise.i18n-ally
+mads-hartmann.bash-ide-vscode
+mattn.lisp
+mhutchie.git-graph
+marp-team.marp-vscode
+mikestead.dotenv
+mishkinf.goto-next-previous-member
+mskelton.one-dark-theme
+mechatroner.rainbow-csv
+ms-azuretools.vscode-docker
+ms-dotnettools.csharp
+ms-kubernetes-tools.vscode-kubernetes-tools
+ms-vscode.cpptools
+ms-vscode-remote.remote-ssh
+ms-vscode.theme-tomorrowkit
+ms-pyright.pyright
+ms-python.python
+msjsdiag.debugger-for-chrome
+ms-toolsai.jupyter
+ms-toolsai.jupyter-renderers
+ms-vscode.anycode
+mvllow.rose-pine
+njpwerner.autodocstring
+octref.vetur
diff --git a/pkgs/applications/editors/vscode/extensions/generate.scala b/pkgs/applications/editors/vscode/extensions/generate.scala
index 08ecdc946b1d..a720e354f5e1 100644
--- a/pkgs/applications/editors/vscode/extensions/generate.scala
+++ b/pkgs/applications/editors/vscode/extensions/generate.scala
@@ -62,7 +62,8 @@ val nixLicenses =
     "Unlicense" -> List("unlicense"),
     "MIT OR Apache-2.0" -> List("mit", "asl20"),
     "GPL-3.0" -> List("gpl3"),
-    "GPL-3.0-or-later" -> List("gpl3Plus")
+    "GPL-3.0-or-later" -> List("gpl3Plus"),
+    "ISC" -> List("isc")
   )
 
 case class Extension(
diff --git a/pkgs/applications/editors/vscode/extensions/generated.nix b/pkgs/applications/editors/vscode/extensions/generated.nix
index 2490678b35b1..09fa6f3a8bc5 100644
--- a/pkgs/applications/editors/vscode/extensions/generated.nix
+++ b/pkgs/applications/editors/vscode/extensions/generated.nix
@@ -9,287 +9,253 @@
     };
     meta.license = [ lib.licenses.mit ];
   };
-  chenglou92.rescript-vscode = buildVscodeMarketplaceExtension {
+  kahole.magit = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "chenglou92";
-      name = "rescript-vscode";
-      version = "1.3.0";
-      sha256 = "0y9icaxhfwlg8gl3wlx5g3ipxmk5f0warki3gg7ga8x9acabn22a";
+      publisher = "kahole";
+      name = "magit";
+      version = "0.6.29";
+      sha256 = "04nf98c1z384zsxkydxv6lvcwzymp7g0x69h8csmpaa3pfydw208";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  foxundermoon.shell-format = buildVscodeMarketplaceExtension {
+  kamadorueda.alejandra = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "foxundermoon";
-      name = "shell-format";
-      version = "7.2.2";
-      sha256 = "00wc0y2wpdjs2pbxm6wj9ghhfsvxyzhw1vjvrnn1jfyl4wh3krvi";
+      publisher = "kamadorueda";
+      name = "alejandra";
+      version = "1.0.0";
+      sha256 = "1ncjzhrc27c3cwl2cblfjvfg23hdajasx8zkbnwx5wk6m2649s88";
     };
+    meta.license = [ lib.licenses.unlicense ];
   };
-  freebroccolo.reasonml = buildVscodeMarketplaceExtension {
+  kddejong.vscode-cfn-lint = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "freebroccolo";
-      name = "reasonml";
-      version = "1.0.38";
-      sha256 = "1nay6qs9vcxd85ra4bv93gg3aqg3r2wmcnqmcsy9n8pg1ds1vngd";
+      publisher = "kddejong";
+      name = "vscode-cfn-lint";
+      version = "0.21.0";
+      sha256 = "1x7w97a34mbjx5pndlil7dhicjv2w0n58b60g5ibpvxlvy49grr2";
     };
     meta.license = [ lib.licenses.asl20 ];
   };
-  gencer.html-slim-scss-css-class-completion = buildVscodeMarketplaceExtension {
+  kubukoz.nickel-syntax = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "gencer";
-      name = "html-slim-scss-css-class-completion";
-      version = "1.7.8";
-      sha256 = "18qws35qvnl0ahk5sxh4mzkw0ib788y1l97ijmpjszs0cd4bfsa6";
+      publisher = "kubukoz";
+      name = "nickel-syntax";
+      version = "0.0.1";
+      sha256 = "010zn58j9kdb2jpxmlfyyyais51pwn7v2c5cfi4051ayd02b9n3s";
     };
+    meta.license = [ lib.licenses.mit ];
   };
-  gitlab.gitlab-workflow = buildVscodeMarketplaceExtension {
+  llvm-vs-code-extensions.vscode-clangd = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "gitlab";
-      name = "gitlab-workflow";
-      version = "3.47.2";
-      sha256 = "1nzaj7sxhbr3hliy7pixhy3xv5pjhha0yix67pa82d6syz5ggqjm";
+      publisher = "llvm-vs-code-extensions";
+      name = "vscode-clangd";
+      version = "0.1.17";
+      sha256 = "1vgk4xsdbx0v6sy09wkb63qz6i64n6qcmpiy49qgh2xybskrrzvf";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
+  lokalise.i18n-ally = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "grapecity";
-      name = "gc-excelviewer";
-      version = "4.2.55";
-      sha256 = "0wavsr1jmi8fli0839livcvl04sj0gc657kcm8nf2a4865jplyf8";
+      publisher = "lokalise";
+      name = "i18n-ally";
+      version = "2.8.1";
+      sha256 = "0m2r3rflb6yx1y8gh9r8b7j8ia6iswhq2q4kxn7z6v8f6y5bndd0";
     };
   };
-  humao.rest-client = buildVscodeMarketplaceExtension {
+  mads-hartmann.bash-ide-vscode = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "humao";
-      name = "rest-client";
-      version = "0.25.0";
-      sha256 = "1j2gzagl5hyy7ry4nn595z0xzr7wbaq9qrm32p0fj1bgk3r6ib5z";
+      publisher = "mads-hartmann";
+      name = "bash-ide-vscode";
+      version = "1.14.0";
+      sha256 = "058z0fil0xpbnay6b5hgd31bgd3k4x3rnfyb8n0a0m198sxrpd5z";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  jkillian.custom-local-formatters = buildVscodeMarketplaceExtension {
+  mattn.lisp = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "jkillian";
-      name = "custom-local-formatters";
-      version = "0.0.6";
-      sha256 = "1xvz4kxws7d7snd6diidrsmz0c5mm9iz8ihiw1vg65r2x8xf900m";
+      publisher = "mattn";
+      name = "lisp";
+      version = "0.1.12";
+      sha256 = "0k10d77ffl6ybmk7mrpmlsawzwppp87aix2a2i24jq7lqnnqb9n7";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  kamikillerto.vscode-colorize = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "kamikillerto";
-      name = "vscode-colorize";
-      version = "0.11.1";
-      sha256 = "1h82b1jz86k2qznprng5066afinkrd7j3738a56idqr3vvvqnbsm";
-    };
-    meta.license = [ lib.licenses.asl20 ];
-  };
-  github.copilot = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "github";
-      name = "copilot";
-      version = "1.31.6194";
-      sha256 = "1305l7alabs8bw6yj7m3pcvihbrag1gmmmg80pb0qxzgj7g2xdd1";
-    };
-  };
-  github.github-vscode-theme = buildVscodeMarketplaceExtension {
+  mhutchie.git-graph = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "github";
-      name = "github-vscode-theme";
-      version = "6.0.0";
-      sha256 = "1vakkwnw43my74j7yjp30kfmmbc37jmr3qia5lvg8sbws3fq40jj";
+      publisher = "mhutchie";
+      name = "git-graph";
+      version = "1.30.0";
+      sha256 = "000zhgzijf3h6abhv4p3cz99ykj6489wfn81j0s691prr8q9lxxh";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  github.vscode-pull-request-github = buildVscodeMarketplaceExtension {
+  marp-team.marp-vscode = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "github";
-      name = "vscode-pull-request-github";
-      version = "0.45.2022063009";
-      sha256 = "1q69l1m9m4jkb809ivmdd63r3c4rfq7zjsj7qmr0sxvks5ypcvyj";
+      publisher = "marp-team";
+      name = "marp-vscode";
+      version = "2.1.0";
+      sha256 = "0x0wssq2nmllxkw8zlbf2mfbhd5gpp7pwxw920kz2ai7x0kk8k3s";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  golang.go = buildVscodeMarketplaceExtension {
+  mikestead.dotenv = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "golang";
-      name = "go";
-      version = "0.34.1";
-      sha256 = "0q0xgmv7g77rnx8mzvaws5lh6za98h9hks06yhyzbc98ylba3gff";
+      publisher = "mikestead";
+      name = "dotenv";
+      version = "1.0.1";
+      sha256 = "0rs57csczwx6wrs99c442qpf6vllv2fby37f3a9rhwc8sg6849vn";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  graphql.vscode-graphql = buildVscodeMarketplaceExtension {
+  mishkinf.goto-next-previous-member = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "graphql";
-      name = "vscode-graphql";
-      version = "0.4.13";
-      sha256 = "19cym6cbhh25xxvj7fa1qrrq78wwac6ah4vlbh6pp0rbsjy2hc8l";
+      publisher = "mishkinf";
+      name = "goto-next-previous-member";
+      version = "0.0.6";
+      sha256 = "07rpnbkb51835gflf4fpr0v7fhj8hgbhsgcz2wpag8wdzdxc3025";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  gruntfuggly.todo-tree = buildVscodeMarketplaceExtension {
+  mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "gruntfuggly";
-      name = "todo-tree";
-      version = "0.0.215";
-      sha256 = "0lyaijsvi1gqidpn8mnnfc0qsnd7an8qg5p2m7l24c767gllkbsq";
+      publisher = "mskelton";
+      name = "one-dark-theme";
+      version = "1.14.2";
+      sha256 = "1bsk9qxvln17imy9g1j3cfghcq9g762d529iskr91fysyq81ywpa";
     };
-    meta.license = [ lib.licenses.mit ];
+    meta.license = [ lib.licenses.isc ];
   };
-  haskell.haskell = buildVscodeMarketplaceExtension {
+  mechatroner.rainbow-csv = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "haskell";
-      name = "haskell";
-      version = "2.2.0";
-      sha256 = "0qgp93m5d5kz7bxlnvlshcd8ms5ag48nk5hb37x02giqcavg4qv0";
+      publisher = "mechatroner";
+      name = "rainbow-csv";
+      version = "2.4.0";
+      sha256 = "0idl63rfn068zamyx5mw3524k3pb98gv32dfbrszxyrrx4kbh1fd";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  hashicorp.terraform = buildVscodeMarketplaceExtension {
+  ms-azuretools.vscode-docker = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "hashicorp";
-      name = "terraform";
-      version = "2.23.0";
-      sha256 = "1vgrchpgp3g69rynjvbv0a4p4rwsbgifvr3pi76xw4fwzw8s3zfy";
+      publisher = "ms-azuretools";
+      name = "vscode-docker";
+      version = "1.22.0";
+      sha256 = "12qfwfqaa6nxm6gg2g7g4m001lh57bbhhbpyawxqk81qnjw3vipr";
     };
-    meta.license = [ lib.licenses.mpl20 ];
   };
-  hookyqr.beautify = buildVscodeMarketplaceExtension {
+  ms-dotnettools.csharp = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "hookyqr";
-      name = "beautify";
-      version = "1.5.0";
-      sha256 = "1c0kfavdwgwham92xrh0gnyxkrl9qlkpv39l1yhrldn8vd10fj5i";
+      publisher = "ms-dotnettools";
+      name = "csharp";
+      version = "1.25.0";
+      sha256 = "1majiy1y2rynpmxgfa4j7c6l7pw1i24mbridp4ral7pmk9n06kjq";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  ibm.output-colorizer = buildVscodeMarketplaceExtension {
+  ms-kubernetes-tools.vscode-kubernetes-tools = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ibm";
-      name = "output-colorizer";
-      version = "0.1.2";
-      sha256 = "0i9kpnlk3naycc7k8gmcxas3s06d67wxr3nnyv5hxmsnsx5sfvb7";
+      publisher = "ms-kubernetes-tools";
+      name = "vscode-kubernetes-tools";
+      version = "1.3.10";
+      sha256 = "0jxscmgvpsm36zjdy99y218dj7wv19jsrqap8h0saks0l0k44via";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  iciclesoft.workspacesort = buildVscodeMarketplaceExtension {
+  ms-vscode.cpptools = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "iciclesoft";
-      name = "workspacesort";
-      version = "1.6.2";
-      sha256 = "0skv1wvj65qw595mwqm5g4y2kg3lbcmzh9s9bf8b3q7bhj1c3j36";
+      publisher = "ms-vscode";
+      name = "cpptools";
+      version = "1.11.0";
+      sha256 = "0vdqx2vvk038rd8jk5wl0wxqjipp4mff5v741ncybv3ly3cifs14";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  ionide.ionide-fsharp = buildVscodeMarketplaceExtension {
+  ms-vscode-remote.remote-ssh = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "ionide";
-      name = "ionide-fsharp";
-      version = "6.0.6";
-      sha256 = "1x2v1k10a58n3lh7mszwmgj9pqhlisa88mrbrykmabrsai1sy1c9";
+      publisher = "ms-vscode-remote";
+      name = "remote-ssh";
+      version = "0.83.2022062315";
+      sha256 = "1k2b2pzg7nsiig6vdag61qgjnxzkb77628cc3sli7d35gq7hqmkf";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  JakeBecker.elixir-ls = buildVscodeMarketplaceExtension {
+  ms-vscode.theme-tomorrowkit = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "JakeBecker";
-      name = "elixir-ls";
-      version = "0.10.0";
-      sha256 = "0klvw14jg3hrb4xcdsp0zrjbqrygrbhphqzb9hx1qa7anp2d8wwb";
+      publisher = "ms-vscode";
+      name = "theme-tomorrowkit";
+      version = "0.1.4";
+      sha256 = "0rrfpwsf2v8mra102b9wjg3wzwpxjlsk0p75g748my54cqjk1ad9";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  influxdata.flux = buildVscodeMarketplaceExtension {
+  ms-pyright.pyright = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "influxdata";
-      name = "flux";
-      version = "1.0.4";
-      sha256 = "102aqijsxpm8h24afv921rb0slfxmigq5b0psm9c18p44wxr30i8";
+      publisher = "ms-pyright";
+      name = "pyright";
+      version = "1.1.257";
+      sha256 = "0ipxy4n0xfzd9p8cgwi0g6njsyfr1nmbl36hsdfqyfpjvbacfpgc";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  irongeek.vscode-env = buildVscodeMarketplaceExtension {
+  ms-python.python = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "irongeek";
-      name = "vscode-env";
-      version = "0.1.0";
-      sha256 = "1ygfx1p38dqpk032n3x0591i274a63axh992gn6z1d45ag9bs6ji";
+      publisher = "ms-python";
+      name = "python";
+      version = "2022.9.11821004";
+      sha256 = "07k1rnshcd0dlbm9zv6qmm3wi22xyk6rb4sk7g6kcid21axnvwap";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  jakebecker.elixir-ls = buildVscodeMarketplaceExtension {
+  msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "jakebecker";
-      name = "elixir-ls";
-      version = "0.10.0";
-      sha256 = "0klvw14jg3hrb4xcdsp0zrjbqrygrbhphqzb9hx1qa7anp2d8wwb";
+      publisher = "msjsdiag";
+      name = "debugger-for-chrome";
+      version = "4.13.0";
+      sha256 = "0r6l804dyinqfk012bmaynv73f07kgnvvxf74nc83pw61vvk5jk9";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  james-yu.latex-workshop = buildVscodeMarketplaceExtension {
+  ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "james-yu";
-      name = "latex-workshop";
-      version = "8.27.2";
-      sha256 = "1aq98sqmfsglr0mi1ls4xp7fikhq61ammq9awg3bfcp5r3lx7jxi";
+      publisher = "ms-toolsai";
+      name = "jupyter";
+      version = "2022.7.1001841019";
+      sha256 = "046j5rhp3d5j7i1m4qlbdmmnjf0bjdrbqbgvhw9z8j998q99kkwg";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  jdinhlife.gruvbox = buildVscodeMarketplaceExtension {
+  ms-toolsai.jupyter-renderers = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "jdinhlife";
-      name = "gruvbox";
-      version = "1.7.0";
-      sha256 = "176q9zbsxhvk5bxwd7pza1xv6vcrdksx9559mxp22ik2sdxp460v";
+      publisher = "ms-toolsai";
+      name = "jupyter-renderers";
+      version = "1.0.8";
+      sha256 = "0cci7lr947mzxdx4cf9l6v5diy4lnlr32zzg2svs41zfdmarbdni";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  jnoortheen.nix-ide = buildVscodeMarketplaceExtension {
+  ms-vscode.anycode = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "jnoortheen";
-      name = "nix-ide";
-      version = "0.1.20";
-      sha256 = "16mmivdssjky11gmih7zp99d41m09r0ii43n17d4i6xwivagi9a3";
+      publisher = "ms-vscode";
+      name = "anycode";
+      version = "0.0.68";
+      sha256 = "13qhp7s5p8lb14kb5q3nrirxh7cz2bhak5nzf7bmh4har9kdjcgf";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  jock.svg = buildVscodeMarketplaceExtension {
+  mvllow.rose-pine = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "jock";
-      name = "svg";
-      version = "1.4.18";
-      sha256 = "09mximd6c843nclk8yi6brg3kkpyxz96ln0mnmgplw34lfqwm0rh";
+      publisher = "mvllow";
+      name = "rose-pine";
+      version = "2.3.0";
+      sha256 = "08vnasx5b3yrwnxsxzkcdaw8w4ybr3mx2jrap3g7fsvqsvv2pqhd";
     };
     meta.license = [ lib.licenses.mit ];
   };
-  johnpapa.vscode-peacock = buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      publisher = "johnpapa";
-      name = "vscode-peacock";
-      version = "4.0.1";
-      sha256 = "1ckm0i8hkfh6zd7bmw1k0fbr3ynn148nbzpxm88whsdhm4wxi1d1";
-    };
-  };
-  styled-components.vscode-styled-components = buildVscodeMarketplaceExtension {
+  njpwerner.autodocstring = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "styled-components";
-      name = "vscode-styled-components";
-      version = "1.7.4";
-      sha256 = "0qx1mvvw0bqa0psm35yxv9lvzw40bp8syjx4sp13502hg63r4h7n";
+      publisher = "njpwerner";
+      name = "autodocstring";
+      version = "0.6.1";
+      sha256 = "11vsvr3pggr6xn7hnljins286x6f5am48lx4x8knyg8r7dp1r39l";
     };
-    meta.license = [ lib.licenses.mit ];
   };
-  justusadam.language-haskell = buildVscodeMarketplaceExtension {
+  octref.vetur = buildVscodeMarketplaceExtension {
     mktplcRef = {
-      publisher = "justusadam";
-      name = "language-haskell";
-      version = "3.6.0";
-      sha256 = "115y86w6n2bi33g1xh6ipz92jz5797d3d00mr4k8dv5fz76d35dd";
+      publisher = "octref";
+      name = "vetur";
+      version = "0.35.0";
+      sha256 = "1l1w83yix8ya7si2g3w64mczh0m992c0cp2q0262qp3y0gspnm2j";
     };
-    meta.license = [ lib.licenses.bsd3 ];
   };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/overrides.nix b/pkgs/applications/editors/vscode/extensions/overrides.nix
index 5aeb78421185..4e125444ce0c 100644
--- a/pkgs/applications/editors/vscode/extensions/overrides.nix
+++ b/pkgs/applications/editors/vscode/extensions/overrides.nix
@@ -7,6 +7,8 @@
 , clojure-lsp
 , callPackage
 , racket-minimal
+, alejandra
+, python3Packages
 }:
 
 let inherit (lib) maintainers licenses;
@@ -154,4 +156,103 @@ self: super: {
   jdinhlife.gruvbox.meta.maintainers = with maintainers; [ imgabe ];
   jnoortheen.nix-ide.meta.maintainers = with maintainers; [ SuperSandro2000 ];
   johnpapa.vscode-peacock.meta.license = licenses.mit;
+  kamadorueda.alejandra = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "alejandra";
+      publisher = "kamadorueda";
+      version = "1.0.0";
+      sha256 = "sha256-COlEjKhm8tK5XfOjrpVUDQ7x3JaOLiYoZ4MdwTL8ktk=";
+    };
+    nativeBuildInputs = [ jq moreutils ];
+    postInstall = ''
+      cd "$out/$installPrefix"
+
+      jq -e '
+        .contributes.configuration.properties."alejandra.program".default =
+          "${alejandra}/bin/alejandra" |
+        .contributes.configurationDefaults."alejandra.program" =
+          "${alejandra}/bin/alejandra"
+      ' \
+      < package.json \
+      | sponge package.json
+    '';
+    meta = with lib; {
+      description = "The Uncompromising Nix Code Formatter";
+      homepage = "https://github.com/kamadorueda/alejandra";
+      license = licenses.unlicense;
+      maintainers = with maintainers; [ kamadorueda ];
+    };
+  };
+  kddejong.vscode-cfn-lint =
+    let
+      inherit (python3Packages) cfn-lint;
+    in
+    buildVscodeMarketplaceExtension {
+      mktplcRef = {
+        name = "vscode-cfn-lint";
+        publisher = "kddejong";
+        version = "0.21.0";
+        sha256 = "sha256-IueXiN+077tiecAsVCzgYksWYTs00mZv6XJVMtRJ/PQ=";
+      };
+
+      nativeBuildInputs = [ jq moreutils ];
+
+      buildInputs = [ cfn-lint ];
+
+      postInstall = ''
+        cd "$out/$installPrefix"
+        jq '.contributes.configuration.properties."cfnLint.path".default = "${cfn-lint}/bin/cfn-lint"' package.json | sponge package.json
+      '';
+
+      meta = with lib; {
+        description = "CloudFormation Linter IDE integration, autocompletion, and documentation";
+        homepage = "https://github.com/aws-cloudformation/cfn-lint-visual-studio-code";
+        license = lib.licenses.asl20;
+        maintainers = with maintainers; [ wolfangaukang ];
+      };
+    };
+  lokalise.i18n-ally.meta.license = lib.licenses.mit;
+  mads-hartmann.bash-ide-vscode.meta.maintainers = with lib.maintainers; [ kamadorueda ];
+  mattn.lisp.meta.maintainers = with maintainers; [ kamadorueda ];
+  mhutchie.git-graph.meta.license = lib.licenses.mit;
+  mishkinf.goto-next-previous-member.meta.license = lib.licenses.mit;
+  mskelton.one-dark-theme.meta.license = lib.licenses.mit;
+  ms-azuretools.vscode-docker.meta.license = lib.licenses.mit;
+  ms-ceintl = callPackage ./language-packs.nix { }; # non-English language packs
+  ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp { };
+  ms-vscode.cpptools = callPackage ./cpptools { };
+  ms-vscode-remote.remote-ssh = callPackage ./remote-ssh { };
+  ms-vscode.theme-tomorrowkit.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ ratsclub ];
+  };
+  ms-pyright.pyright.meta.maintainers = with maintainers; [ ratsclub ];
+  ms-python.python = callPackage ./python {
+    extractNuGet = callPackage ./python/extract-nuget.nix { };
+  };
+  msjsdiag.debugger-for-chrome.meta.license = lib.licenses.mit;
+  ms-toolsai.jupyter = callPackage ./ms-toolsai-jupyter { };
+  ms-vscode.anycode.meta.license = lib.licenses.mit;
+  # Search for "latest" doesn't seem to work for this extension.
+  naumovs.color-highlight = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "color-highlight";
+      publisher = "naumovs";
+      version = "2.5.0";
+      sha256 = "sha256-dYMDV84LEGXUjt/fbsSy3BVM5SsBHcPaDDll8KjPIWY=";
+    };
+    meta = with lib; {
+      changelog = "https://marketplace.visualstudio.com/items/naumovs.color-highlight/changelog";
+      description = "Highlight web colors in your editor";
+      downloadPage = "https://marketplace.visualstudio.com/items?itemName=naumovs.color-highlight";
+      homepage = "https://github.com/enyancc/vscode-ext-color-highlight";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ datafoo ];
+    };
+  };
+  njpwerner.autodocstring.meta = {
+    license = licenses.mit;
+    maintainers = with maintainers; [ kamadorueda ];
+  };
+  octref.vetur.meta.license = lib.licenses.mit;
 }
