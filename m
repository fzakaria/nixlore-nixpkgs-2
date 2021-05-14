From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: remove period from end of meta.description
Date: Fri, 14 May 2021 18:12:38 +0000
Message-ID: <123015.patch.263822067f8a@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015/commits/263822067f8a7a8272d42c776258a75b7392627d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually take care of the remaining cases.
---
 .../haskell-modules/hackage-packages.nix      | 36 +++++++++----------
 .../quicklisp-to-nix-output/calispel.nix      |  3 +-
 .../quicklisp-to-nix-output/cl-hooks.nix      |  3 +-
 .../cl-ppcre-template.nix                     |  6 +---
 .../cl-unification.nix                        |  4 +--
 .../quicklisp-to-nix-output/hunchentoot.nix   |  2 +-
 .../quicklisp-to-nix-output/jpl-queues.nix    |  3 +-
 .../quicklisp-to-nix-output/lfarm-common.nix  |  3 +-
 .../quicklisp-to-nix-output/mgl-pax.nix       |  3 +-
 .../more-conditions.nix                       |  3 +-
 .../named-readtables.nix                      |  3 +-
 .../pythonic-string-reader.nix                |  3 +-
 .../split-sequence.nix                        |  3 +-
 .../trivia_dot_trivial.nix                    |  4 +--
 .../xml_dot_location.nix                      |  3 +-
 .../ocaml-modules/dtoa/default.nix            |  2 +-
 .../python-modules/pydash/default.nix         |  2 +-
 .../sphinxcontrib-htmlhelp/default.nix        |  2 +-
 .../sphinxcontrib-serializinghtml/default.nix |  2 +-
 .../python-modules/whoosh/default.nix         |  3 +-
 .../poetry2nix/pkgs/poetry/pyproject.toml     |  2 +-
 .../tools/rust/sqlx-cli/default.nix           |  2 +-
 pkgs/os-specific/darwin/trash/default.nix     |  3 +-
 pkgs/top-level/perl-packages.nix              |  2 +-
 24 files changed, 41 insertions(+), 61 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 8d3ef94159fd..738af9e2e2f1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -43511,7 +43511,7 @@ self: {
        version = "0.1.0.0";
        sha256 = "03gx3ylxz7xa86ngi33dm347ni6a4mcq4fizlx3majpfdk5fs38c";
        libraryHaskellDepends = [ base blaze-html blaze-markup ];
-       description = "..";
+       description = "";
        license = lib.licenses.mit;
      }) {};
 
@@ -45412,7 +45412,7 @@ self: {
        testHaskellDepends = [
          base containers doctest either-list-functions text
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
        broken = true;
@@ -45429,7 +45429,7 @@ self: {
        libraryHaskellDepends = [
          base bricks-internal containers hedgehog template-haskell text
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -45450,7 +45450,7 @@ self: {
          base bricks-internal bricks-internal-test bricks-rendering
          bricks-syntax containers doctest hedgehog parsec text
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -45471,7 +45471,7 @@ self: {
          base bricks-internal bricks-internal-test bricks-syntax containers
          doctest hedgehog template-haskell text
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -45492,7 +45492,7 @@ self: {
          base bricks-internal containers doctest either-list-functions
          exceptions hint text
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -69232,7 +69232,7 @@ self: {
        version = "0.1.0.0";
        sha256 = "1w8r4vw731dmam8vcidz9a4wb2swqd5djsf9vkkxihxnphh0a1x5";
        libraryHaskellDepends = [ base bytestring vector ];
-       description = "Read/write arbitrary binary layouts to a \"Data.Vector.Storable\".";
+       description = "Read/write arbitrary binary layouts to a \"Data.Vector.Storable\"";
        license = lib.licenses.bsd3;
      }) {};
 
@@ -69692,7 +69692,7 @@ self: {
        version = "20090215.0";
        sha256 = "0h6z4yibjbnzck2fvh9mnppz9j0lzgx8nzmzm08q5yzmzjydy3rk";
        libraryHaskellDepends = [ base vector-space ];
-       description = "Deprecated. Now called \"spacepart\". Space partitioning data structures.";
+       description = "Deprecated. Now called \"spacepart\". Space partitioning data structures";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        broken = true;
@@ -70774,7 +70774,7 @@ self: {
          base bytestring cereal containers criterion QuickCheck
          quickcheck-instances
        ];
-       description = "This packge is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package.";
+       description = "This packge is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        broken = true;
@@ -76776,7 +76776,7 @@ self: {
          base Chart Chart-cairo colour containers data-default-class
          distribution lens
        ];
-       description = "Easily plot distributions from the distribution package.";
+       description = "Easily plot distributions from the distribution package";
        license = lib.licenses.asl20;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -96934,7 +96934,7 @@ self: {
          base containers HUnit mtl QuickCheck random test-framework
          test-framework-hunit test-framework-quickcheck2 time
        ];
-       description = "Translates high-level definitions of \"fuzzily\" scheduled objects (e.g. play this commercial 10 times per hour between 9:00-13:00) to a list of accurately scheduled objects using glpk-hs.";
+       description = "Translates high-level definitions of \"fuzzily\" scheduled objects (e.g. play this commercial 10 times per hour between 9:00-13:00) to a list of accurately scheduled objects using glpk-hs";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
        broken = true;
@@ -99985,7 +99985,7 @@ self: {
        version = "0.1.0.2";
        sha256 = "1pf40nc3jzprv4wn9h8mr0nhzxzilffgkapxg3k0qksfxydzv7pp";
        libraryHaskellDepends = [ base containers ];
-       description = "A \"System.Console.GetOpt\" wrapper to make simple use case easy.";
+       description = "A \"System.Console.GetOpt\" wrapper to make simple use case easy";
        license = lib.licenses.bsd3;
      }) {};
 
@@ -115908,7 +115908,7 @@ self: {
          base cairo diagrams-cairo diagrams-core diagrams-lib glib gtk
          happlets lens linear mtl semigroups text time
        ];
-       description = "The \"Haskell Applets\" Gtk+ ver. 2 back-end for \"happlets\".";
+       description = "The \"Haskell Applets\" Gtk+ ver. 2 back-end for \"happlets\"";
        license = "AGPL";
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -156350,7 +156350,7 @@ self: {
        executableHaskellDepends = [
          base bytestring haskeline lambdaBase mtl network
        ];
-       description = "..";
+       description = "";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -203644,7 +203644,7 @@ self: {
        libraryHaskellDepends = [
          base containers exceptions extra polysemy polysemy-zoo
        ];
-       description = "Extra Input and Output functions for polysemy.";
+       description = "Extra Input and Output functions for polysemy";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
      }) {};
@@ -232655,7 +232655,7 @@ self: {
          wai-websockets warp websockets
        ];
        executableHaskellDepends = [ base purescript-bridge ];
-       description = "When REST is not enough ..";
+       description = "When REST is not enough";
        license = lib.licenses.bsd3;
      }) {};
 
@@ -253352,7 +253352,7 @@ self: {
          array base bytestring containers criterion deepseq directory
          filepath time
        ];
-       description = "Reading, writing and manipulating \".tar\" archive files.";
+       description = "Reading, writing and manipulating \".tar\" archive files";
        license = lib.licenses.bsd3;
      }) {};
 
@@ -253381,7 +253381,7 @@ self: {
          array base bytestring containers criterion deepseq hpath-directory
          hpath-filepath hpath-posix safe-exceptions these time unix word8
        ];
-       description = "Reading, writing and manipulating \".tar\" archive files.";
+       description = "Reading, writing and manipulating \".tar\" archive files";
        license = lib.licenses.bsd3;
      }) {};
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/calispel.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/calispel.nix
index d970f413bee9..34ec15f7d7f2 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/calispel.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/calispel.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "calispel-test" ];
 
-  description = "Thread-safe message-passing channels, in the style of
-the occam programming language.";
+  description = "Thread-safe message-passing channels, in the style of the occam programming language";
 
   deps = [ args."alexandria" args."bordeaux-threads" args."eager-future2" args."jpl-queues" args."jpl-util" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-hooks.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-hooks.nix
index 58e7b2d44b2e..7af704770c59 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-hooks.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-hooks.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "cl-hooks/test" ];
 
-  description = "This system provides the hooks extension point
-mechanism (as known, e.g., from GNU Emacs).";
+  description = "This system provides the hooks extension point mechanism (as known, e.g., from GNU Emacs)";
 
   deps = [ args."alexandria" args."anaphora" args."closer-mop" args."fiveam" args."let-plus" args."trivial-garbage" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-ppcre-template.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-ppcre-template.nix
index a09ba7cdc608..a2386912f6a7 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-ppcre-template.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-ppcre-template.nix
@@ -4,11 +4,7 @@ rec {
   baseName = "cl-ppcre-template";
   version = "cl-unification-20200925-git";
 
-  description = "A system used to conditionally load the CL-PPCRE Template.
-
-This system is not required and it is handled only if CL-PPCRE is
-available.  If it is, then the library provides the
-REGULAR-EXPRESSION-TEMPLATE.";
+  description = "A system used to conditionally load the CL-PPCRE Template";
 
   deps = [ args."cl-ppcre" args."cl-unification" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-unification.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-unification.nix
index 0f84f3400ec5..e4f9f6fd31e0 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-unification.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/cl-unification.nix
@@ -4,9 +4,7 @@ rec {
   baseName = "cl-unification";
   version = "20200925-git";
 
-  description = "The CL-UNIFICATION system.
-
-The system contains the definitions for the 'unification' machinery.";
+  description = "The CL-UNIFICATION system";
 
   deps = [ ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/hunchentoot.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/hunchentoot.nix
index 9bada7ef5667..c202cb30b223 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/hunchentoot.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/hunchentoot.nix
@@ -9,7 +9,7 @@ rec {
   description = "Hunchentoot is a HTTP server based on USOCKET and
   BORDEAUX-THREADS.  It supports HTTP 1.1, serves static files, has a
   simple framework for user-defined handlers and can be extended
-  through subclassing.";
+  through subclassing";
 
   deps = [ args."alexandria" args."babel" args."bordeaux-threads" args."cffi" args."chunga" args."cl_plus_ssl" args."cl-base64" args."cl-fad" args."cl-ppcre" args."cl-who" args."cxml-stp" args."drakma" args."flexi-streams" args."md5" args."rfc2388" args."split-sequence" args."swank" args."trivial-backtrace" args."trivial-features" args."trivial-garbage" args."trivial-gray-streams" args."usocket" args."xpath" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/jpl-queues.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/jpl-queues.nix
index 0100a58a44da..83ec5be75109 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/jpl-queues.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/jpl-queues.nix
@@ -4,8 +4,7 @@ rec {
   baseName = "jpl-queues";
   version = "0.1";
 
-  description = "A few different kinds of queues, with optional
-multithreading synchronization.";
+  description = "A few different kinds of queues, with optional multithreading synchronization";
 
   deps = [ args."alexandria" args."bordeaux-threads" args."jpl-util" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/lfarm-common.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/lfarm-common.nix
index 5e0170a5867d..2f38dfac3b95 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/lfarm-common.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/lfarm-common.nix
@@ -4,8 +4,7 @@ rec {
   baseName = "lfarm-common";
   version = "lfarm-20150608-git";
 
-  description = "(private) Common components of lfarm, a library for distributing
-work across machines.";
+  description = "(private) Common components of lfarm, a library for distributing work across machines";
 
   deps = [ args."alexandria" args."bordeaux-threads" args."cl-store" args."flexi-streams" args."split-sequence" args."trivial-gray-streams" args."usocket" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/mgl-pax.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/mgl-pax.nix
index c22acbce4f0c..714c7e19c655 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/mgl-pax.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/mgl-pax.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "mgl-pax/test" ];
 
-  description = "Exploratory programming tool and documentation
-  generator.";
+  description = "Exploratory programming tool and documentation generator";
 
   deps = [ args."_3bmd" args."_3bmd-ext-code-blocks" args."alexandria" args."babel" args."bordeaux-threads" args."cl-fad" args."colorize" args."esrap" args."html-encode" args."ironclad" args."named-readtables" args."pythonic-string-reader" args."split-sequence" args."swank" args."trivial-features" args."trivial-with-current-source-form" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/more-conditions.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/more-conditions.nix
index 3d2cd35b3088..ed1b25779b4a 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/more-conditions.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/more-conditions.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "more-conditions/test" ];
 
-  description = "This system provides some generic condition classes in
-                conjunction with support functions and macros.";
+  description = "This system provides some generic condition classes in conjunction with support functions and macros";
 
   deps = [ args."alexandria" args."closer-mop" args."fiveam" args."let-plus" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/named-readtables.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/named-readtables.nix
index 7f2fcc47454a..7600e6f3a6e1 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/named-readtables.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/named-readtables.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "named-readtables/test" ];
 
-  description = "Library that creates a namespace for named readtable
-  akin to the namespace of packages.";
+  description = "Library that creates a namespace for named readtable akin to the namespace of packages";
 
   deps = [ ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/pythonic-string-reader.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/pythonic-string-reader.nix
index 10809743daf4..0308c003f287 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/pythonic-string-reader.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/pythonic-string-reader.nix
@@ -4,8 +4,7 @@ rec {
   baseName = "pythonic-string-reader";
   version = "20180711-git";
 
-  description = "A simple and unintrusive read table modification that allows for
-simple string literal definition that doesn't require escaping characters.";
+  description = "A simple and unintrusive read table modification that allows for simple string literal definition that doesn't require escaping characters";
 
   deps = [ args."named-readtables" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/split-sequence.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/split-sequence.nix
index af13c59c286e..f0edf417aca3 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/split-sequence.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/split-sequence.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "split-sequence/tests" ];
 
-  description = "Splits a sequence into a list of subsequences
-  delimited by objects satisfying a test.";
+  description = "Splits a sequence into a list of subsequences delimited by objects satisfying a test";
 
   deps = [ args."fiveam" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/trivia_dot_trivial.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/trivia_dot_trivial.nix
index 3fe1ddbd06c6..2c40cac1e43b 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/trivia_dot_trivial.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/trivia_dot_trivial.nix
@@ -4,9 +4,7 @@ rec {
   baseName = "trivia_dot_trivial";
   version = "trivia-20210411-git";
 
-  description = "Base level system of Trivia with a trivial optimizer.
- Systems that intend to enhance Trivia should depend on this package, not the TRIVIA system,
- in order to avoid the circular dependency.";
+  description = "Base level system of Trivia with a trivial optimizer";
 
   deps = [ args."alexandria" args."closer-mop" args."lisp-namespace" args."trivia_dot_level0" args."trivia_dot_level1" args."trivia_dot_level2" args."trivial-cltl2" ];
 
diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-output/xml_dot_location.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-output/xml_dot_location.nix
index a7d23952d8cd..d02edad4b26d 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-output/xml_dot_location.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-output/xml_dot_location.nix
@@ -6,8 +6,7 @@ rec {
 
   parasites = [ "xml.location/test" ];
 
-  description = "This system provides a convenient interface for
- manipulating XML data. It is inspired by the xmltio library.";
+  description = "This system provides a convenient interface for manipulating XML data. It is inspired by the xmltio library";
 
   deps = [ args."alexandria" args."anaphora" args."babel" args."cl-ppcre" args."closer-mop" args."closure-common" args."cxml" args."cxml-stp" args."iterate" args."let-plus" args."lift" args."more-conditions" args."parse-number" args."puri" args."split-sequence" args."trivial-features" args."trivial-gray-streams" args."xpath" args."yacc" ];
 
diff --git a/pkgs/development/ocaml-modules/dtoa/default.nix b/pkgs/development/ocaml-modules/dtoa/default.nix
index 44bc5d7498bf..d73b885f18bf 100644
--- a/pkgs/development/ocaml-modules/dtoa/default.nix
+++ b/pkgs/development/ocaml-modules/dtoa/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/flowtype/ocaml-dtoa";
-    description = "Converts OCaml floats into strings (doubles to ascii, \"d to a\"), using the efficient Grisu3 algorithm.";
+    description = "Converts OCaml floats into strings (doubles to ascii, \"d to a\"), using the efficient Grisu3 algorithm";
     license = licenses.mit;
     maintainers = [ maintainers.eqyiel ];
   };
diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 7d75896397f3..9d8e42cca100 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/dgilland/pydash";
-    description = "The kitchen sink of Python utility libraries for doing \"stuff\" in a functional way. Based on the Lo-Dash Javascript library.";
+    description = "The kitchen sink of Python utility libraries for doing \"stuff\" in a functional way. Based on the Lo-Dash Javascript library";
     license = licenses.mit;
     maintainers = with maintainers; [ ma27 ];
   };
diff --git a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
index aa57f1c72396..cab39ac1029f 100644
--- a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "sphinxcontrib-htmlhelp is a sphinx extension which ..";
+    description = "sphinxcontrib-htmlhelp is a sphinx extension which renders HTML help files";
     homepage = "http://sphinx-doc.org/";
     license = licenses.bsd0;
   };
diff --git a/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix b/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
index b898e9cb67d2..b145547a76c5 100644
--- a/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "sphinxcontrib-serializinghtml is a sphinx extension which outputs \"serialized\" HTML files (json and pickle).";
+    description = "sphinxcontrib-serializinghtml is a sphinx extension which outputs \"serialized\" HTML files (json and pickle)";
     homepage = "http://sphinx-doc.org/";
     license = licenses.bsd0;
   };
diff --git a/pkgs/development/python-modules/whoosh/default.nix b/pkgs/development/python-modules/whoosh/default.nix
index d3ff703f694a..0ddc1aa4e3a6 100644
--- a/pkgs/development/python-modules/whoosh/default.nix
+++ b/pkgs/development/python-modules/whoosh/default.nix
@@ -21,8 +21,7 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "Fast, pure-Python full text indexing, search, and spell
-checking library.";
+    description = "Fast, pure-Python full text indexing, search, and spellchecking library";
     homepage    = "https://bitbucket.org/mchaput/whoosh";
     license     = licenses.bsd2;
     maintainers = with maintainers; [ nand0p ];
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
index 02f6dabc86fc..be154970d71a 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/pyproject.toml
@@ -1,7 +1,7 @@
 [tool.poetry]
 name = "poetry"
 version = "1.1.5"
-description = "Python dependency management and packaging made easy."
+description = "Python dependency management and packaging made easy"
 authors = [
     "Sébastien Eustace <sebastien@eustace.io>"
 ]
diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
index d13481804c47..e817ea466f0c 100644
--- a/pkgs/development/tools/rust/sqlx-cli/default.nix
+++ b/pkgs/development/tools/rust/sqlx-cli/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description =
-      "SQLx's associated command-line utility for managing databases, migrations, and enabling offline mode with sqlx::query!() and friends.";
+      "SQLx's associated command-line utility for managing databases, migrations, and enabling offline mode with sqlx::query!() and friends";
     homepage = "https://github.com/launchbadge/sqlx";
     license = licenses.asl20;
     maintainers = with maintainers; [ greizgh ];
diff --git a/pkgs/os-specific/darwin/trash/default.nix b/pkgs/os-specific/darwin/trash/default.nix
index a239f6607b1f..d896ed1f7411 100644
--- a/pkgs/os-specific/darwin/trash/default.nix
+++ b/pkgs/os-specific/darwin/trash/default.nix
@@ -26,8 +26,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://github.com/ali-rantakari/trash";
-    description = "Small command-line program for OS X that moves files or
-    folders to the trash.";
+    description = "Small command-line program for OS X that moves files or folders to the trash";
     platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
   };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d1512af74c21..04f42394233c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22592,7 +22592,7 @@ let
       sha256 = "29e9e2133951046c78f205f1b3e8df62c90e114f0e08fa06b817766a0f808b12";
     };
     meta = {
-      description = "Variable ties made much easier: much, much, much easier.";
+      description = "Variable ties made much easier: much, much, much easier";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
