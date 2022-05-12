From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/64] treewide: fix additional misspellings and "JavaScript" capitalization
Date: Thu, 12 May 2022 06:18:21 +0000
Message-ID: <172663.patch.d652fb9bf25c@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/d652fb9bf25c0675620a8962700396570dd90f86
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md              | 6 +++---
 doc/languages-frameworks/vim.section.md                     | 2 +-
 nixos/modules/services/monitoring/graphite.nix              | 4 ++--
 pkgs/development/compilers/elm/default.nix                  | 2 +-
 pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix | 2 +-
 pkgs/development/interpreters/duktape/default.nix           | 2 +-
 pkgs/development/interpreters/duktape/duktape.pc.in         | 2 +-
 pkgs/development/interpreters/mujs/default.nix              | 2 +-
 pkgs/development/interpreters/quickjs/default.nix           | 2 +-
 pkgs/development/libraries/cjose/default.nix                | 2 +-
 pkgs/development/libraries/jose/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/janestreet/0.14.nix          | 2 +-
 pkgs/development/python-modules/flask-assets/default.nix    | 2 +-
 pkgs/development/python-modules/rjsmin/default.nix          | 2 +-
 pkgs/development/python-modules/sjcl/default.nix            | 2 +-
 pkgs/development/tools/misc/ctags/wrapped.nix               | 2 +-
 pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix       | 2 +-
 pkgs/development/tools/quick-lint-js/default.nix            | 2 +-
 pkgs/servers/sql/postgresql/ext/plv8.nix                    | 2 +-
 pkgs/tools/security/subjs/default.nix                       | 6 +++---
 20 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 817317804923..794a1ae4333a 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -1,4 +1,4 @@
-# Javascript {#language-javascript}
+# JavaScript {#language-javascript}
 
 ## Introduction {#javascript-introduction}
 
@@ -85,7 +85,7 @@ you will still need to commit the modified version of the lock files, but at lea
 
 each tool has an abstraction to just build the node_modules (dependencies) directory. you can always use the stdenv.mkDerivation with the node_modules to build the package (symlink the node_modules directory and then use the package build command). the node_modules abstraction can be also used to build some web framework frontends. For an example of this see how [plausible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/web-apps/plausible/default.nix) is built. mkYarnModules to make the derivation containing node_modules. Then when building the frontend you can just symlink the node_modules directory
 
-## Javascript packages inside nixpkgs {#javascript-packages-nixpkgs}
+## JavaScript packages inside nixpkgs {#javascript-packages-nixpkgs}
 
 The `pkgs/development/node-packages` folder contains a generated collection of
 [NPM packages](https://npmjs.com/) that can be installed with the Nix package
@@ -121,7 +121,7 @@ requires `node-gyp-build`, so [we override](https://github.com/NixOS/nixpkgs/blo
     };
 ```
 
-### Adding and Updating Javascript packages in nixpkgs
+### Adding and Updating JavaScript packages in nixpkgs
 
 To add a package from NPM to nixpkgs:
 
diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index 563fdf45a861..d57a25f9d6cf 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -326,7 +326,7 @@ Sometimes plugins require an override that must be changed when the plugin is up
 
 To add a new plugin, run `./update.py --add "[owner]/[name]"`. **NOTE**: This script automatically commits to your git repository. Be sure to check out a fresh branch before running.
 
-Finally, there are some plugins that are also packaged in nodePackages because they have Javascript-related build steps, such as running webpack. Those plugins are not listed in `vim-plugin-names` or managed by `update.py` at all, and are included separately in `overrides.nix`. Currently, all these plugins are related to the `coc.nvim` ecosystem of Language Server Protocol integration with vim/neovim.
+Finally, there are some plugins that are also packaged in nodePackages because they have JavaScript-related build steps, such as running webpack. Those plugins are not listed in `vim-plugin-names` or managed by `update.py` at all, and are included separately in `overrides.nix`. Currently, all these plugins are related to the `coc.nvim` ecosystem of Language Server Protocol integration with vim/neovim.
 
 ## Updating plugins in nixpkgs {#updating-plugins-in-nixpkgs}
 
diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index baa943302a00..b98c2d29ca43 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -244,14 +244,14 @@ in {
       };
 
       blacklist = mkOption {
-        description = "Any metrics received which match one of the experssions will be dropped.";
+        description = "Any metrics received which match one of the expressions will be dropped.";
         default = null;
         type = types.nullOr types.str;
         example = "^some\\.noisy\\.metric\\.prefix\\..*";
       };
 
       whitelist = mkOption {
-        description = "Only metrics received which match one of the experssions will be persisted.";
+        description = "Only metrics received which match one of the expressions will be persisted.";
         default = null;
         type = types.nullOr types.str;
         example = ".*";
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 0ccca6e65548..4dcdfb189d6a 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -205,7 +205,7 @@ in lib.makeScope pkgs.newScope (self: with self; {
 
       elm-optimize-level-2 = nodePkgs."elm-optimize-level-2" // {
         meta = with lib; nodePkgs."elm-optimize-level-2".meta // {
-          description = "A second level of optimization for the Javascript that the Elm Compiler produces";
+          description = "A second level of optimization for the JavaScript that the Elm Compiler produces";
           homepage = "https://github.com/mdgriffith/elm-optimize-level-2";
           license = licenses.bsd3;
           maintainers = [ maintainers.turbomack ];
diff --git a/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix b/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
index fbb5b458d08b..2c9e47febd7e 100644
--- a/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
+++ b/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/mlochbaum/BQN/";
-    description = "The original BQN implementation in Javascript";
+    description = "The original BQN implementation in JavaScript";
     license = licenses.isc;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.all;
diff --git a/pkgs/development/interpreters/duktape/default.nix b/pkgs/development/interpreters/duktape/default.nix
index 3d52eda7660e..3a5a084479ec 100644
--- a/pkgs/development/interpreters/duktape/default.nix
+++ b/pkgs/development/interpreters/duktape/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
-    description = "An embeddable Javascript engine, with a focus on portability and compact footprint";
+    description = "An embeddable JavaScript engine, with a focus on portability and compact footprint";
     homepage = "https://duktape.org/";
     downloadPage = "https://duktape.org/download.html";
     license = licenses.mit;
diff --git a/pkgs/development/interpreters/duktape/duktape.pc.in b/pkgs/development/interpreters/duktape/duktape.pc.in
index d34edb320e2e..d284290e2a9d 100644
--- a/pkgs/development/interpreters/duktape/duktape.pc.in
+++ b/pkgs/development/interpreters/duktape/duktape.pc.in
@@ -4,7 +4,7 @@ libdir=${exec_prefix}/lib
 includedir=${prefix}/include
 
 Name: duktape
-Description: An embeddable Javascript engine, with a focus on portability and compact footprint
+Description: An embeddable JavaScript engine, with a focus on portability and compact footprint
 Version: @version@
 Libs: -L${libdir} -lduktape
 Cflags: -I${includedir}
diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
index 062647416b15..ecf9d62de169 100644
--- a/pkgs/development/interpreters/mujs/default.nix
+++ b/pkgs/development/interpreters/mujs/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://mujs.com/";
-    description = "A lightweight, embeddable Javascript interpreter";
+    description = "A lightweight, embeddable JavaScript interpreter";
     platforms = platforms.unix;
     maintainers = with maintainers; [ pSub ];
     license = licenses.isc;
diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
index cc5487183db3..087661e153fe 100644
--- a/pkgs/development/interpreters/quickjs/default.nix
+++ b/pkgs/development/interpreters/quickjs/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "A small and embeddable Javascript engine";
+    description = "A small and embeddable JavaScript engine";
     homepage = "https://bellard.org/quickjs/";
     maintainers = with maintainers; [ stesie AndersonTorres ];
     platforms = platforms.linux;
diff --git a/pkgs/development/libraries/cjose/default.nix b/pkgs/development/libraries/cjose/default.nix
index 57b5c6c1b8bf..59d2b340e3f8 100644
--- a/pkgs/development/libraries/cjose/default.nix
+++ b/pkgs/development/libraries/cjose/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/cisco/cjose";
     changelog = "https://github.com/cisco/cjose/blob/${version}/CHANGELOG.md";
-    description = "C library for Javascript Object Signing and Encryption";
+    description = "C library for JavaScript Object Signing and Encryption";
     license = licenses.mit;
     maintainers = with maintainers; [ midchildan ];
     platforms = platforms.all;
diff --git a/pkgs/development/libraries/jose/default.nix b/pkgs/development/libraries/jose/default.nix
index b15fead62699..913a67d0f316 100644
--- a/pkgs/development/libraries/jose/default.nix
+++ b/pkgs/development/libraries/jose/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = {
-    description = "C-language implementation of Javascript Object Signing and Encryption";
+    description = "C-language implementation of JavaScript Object Signing and Encryption";
     homepage = "https://github.com/latchset/jose";
     maintainers = with lib.maintainers; [ fpletz ];
     license = lib.licenses.asl20;
diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index cee30da45c9e..580035cce4b1 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -881,7 +881,7 @@ with self;
     pname = "zarith_stubs_js";
     hash = "16p4bn5spkrx31fr4np945v9mwdq55706v3wl19s5fy6x83gvb86";
     minimumOCamlVersion = "4.04.2";
-    meta.description = "Javascripts stubs for the Zarith library";
+    meta.description = "JavaScript stubs for the Zarith library";
     doCheck = false; # requires workspace with zarith
   };
 
diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
index 390657e9c823..720bd490e899 100644
--- a/pkgs/development/python-modules/flask-assets/default.nix
+++ b/pkgs/development/python-modules/flask-assets/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/miracle2k/flask-assets";
-    description = "Asset management for Flask, to compress and merge CSS and Javascript files";
+    description = "Asset management for Flask, to compress and merge CSS and JavaScript files";
     license = licenses.bsd2;
     maintainers = with maintainers; [ abbradar ];
   };
diff --git a/pkgs/development/python-modules/rjsmin/default.nix b/pkgs/development/python-modules/rjsmin/default.nix
index 2dbc72b1d0ca..cc1cbf0a350b 100644
--- a/pkgs/development/python-modules/rjsmin/default.nix
+++ b/pkgs/development/python-modules/rjsmin/default.nix
@@ -15,6 +15,6 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "http://opensource.perlig.de/rjsmin/";
     license = licenses.asl20;
-    description = "Javascript minifier written in python";
+    description = "JavaScript minifier written in Python";
   };
 }
diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
index 41da6669b54f..8cd101175fa0 100644
--- a/pkgs/development/python-modules/sjcl/default.nix
+++ b/pkgs/development/python-modules/sjcl/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "Decrypt and encrypt messages compatible to the \"Stanford Javascript Crypto Library (SJCL)\" message format. This is a wrapper around pycrypto.";
+    description = "Decrypt and encrypt messages compatible to the \"Stanford JavaScript Crypto Library (SJCL)\" message format. This is a wrapper around pycrypto.";
     homepage = "https://github.com/berlincode/sjcl";
     license = licenses.bsd3;
     maintainers = with maintainers; [ binsky ];
diff --git a/pkgs/development/tools/misc/ctags/wrapped.nix b/pkgs/development/tools/misc/ctags/wrapped.nix
index f658e78d5db0..e135dfa8a8d5 100644
--- a/pkgs/development/tools/misc/ctags/wrapped.nix
+++ b/pkgs/development/tools/misc/ctags/wrapped.nix
@@ -53,7 +53,7 @@ with pkgs.lib;
     "--regex-PHP=/function[ \\t]+([^ (]*)/\\1/f/"
   ];
 
-  # Javascript: also find unnamed functions and funtions beeing passed within a dict.
+  # JavaScript: also find unnamed functions and functions beeing passed within a dict.
   # the dict properties is used to implement duck typing in frameworks
   # var foo = function () { ... }
   # {
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
index 7805ca264035..5483c90d4cae 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
@@ -20,7 +20,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [ menhirLib yojson ];
 
   meta = {
-    description = "Compiler from OCaml bytecode to Javascript";
+    description = "Compiler from OCaml bytecode to JavaScript";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.vbgl ];
     homepage = "https://ocsigen.org/js_of_ocaml/";
diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
index 43a7fa494ba4..33bf3530bce4 100644
--- a/pkgs/development/tools/quick-lint-js/default.nix
+++ b/pkgs/development/tools/quick-lint-js/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "Find bugs in Javascript programs";
+    description = "Find bugs in JavaScript programs";
     homepage = "https://quick-lint-js.com";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ratsclub ];
diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
index eaf9c389e926..615cd196a652 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8.nix
@@ -78,7 +78,7 @@ let self = stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
+    description = "V8 Engine JavaScript Procedural Language add-on for PostgreSQL";
     homepage = "https://plv8.github.io/";
     maintainers = with maintainers; [ volth marsam ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/tools/security/subjs/default.nix b/pkgs/tools/security/subjs/default.nix
index 65d3f18be794..eafcdc400b06 100644
--- a/pkgs/tools/security/subjs/default.nix
+++ b/pkgs/tools/security/subjs/default.nix
@@ -19,10 +19,10 @@ buildGoModule rec {
   ldflags = [ "-s" "-w" "-X main.AppVersion=${version}" ];
 
   meta = with lib; {
-    description = "Fetcher for Javascript files";
+    description = "Fetcher for JavaScript files";
     longDescription = ''
-      subjs fetches Javascript files from a list of URLs or subdomains.
-      Analyzing Javascript files can help you find undocumented endpoints,
+      subjs fetches JavaScript files from a list of URLs or subdomains.
+      Analyzing JavaScript files can help you find undocumented endpoints,
       secrets and more.
     '';
     homepage = "https://github.com/lc/subjs";
