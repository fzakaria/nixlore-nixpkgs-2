From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] Misc updates, mostly docs
Date: Sun, 06 Nov 2022 13:11:46 +0000
Message-ID: <199851.patch.ce1e3b741b6c@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/ce1e3b741b6c2e808d746f1ac9a23f9c5e2f9a5f
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/README.md  | 101 ++++++-
 .../development/lisp-modules-lite/default.nix | 262 +++++++++++++++---
 .../examples/flake-develop/.envrc             |   1 +
 .../examples/flake-develop/README.md          |  24 ++
 .../examples/flake-develop/flake.nix          |  26 ++
 .../examples/flake/default.nix                |  16 --
 .../examples/nix-shell/.envrc                 |   1 +
 .../examples/nix-shell/README.md              |  22 ++
 .../examples/nix-shell/default.nix            |  10 +
 9 files changed, 394 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake-develop/.envrc
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake-develop/README.md
 create mode 100644 pkgs/development/lisp-modules-lite/examples/flake-develop/flake.nix
 delete mode 100644 pkgs/development/lisp-modules-lite/examples/flake/default.nix
 create mode 100644 pkgs/development/lisp-modules-lite/examples/nix-shell/.envrc
 create mode 100644 pkgs/development/lisp-modules-lite/examples/nix-shell/README.md
 create mode 100644 pkgs/development/lisp-modules-lite/examples/nix-shell/default.nix

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
index 69bb7754698c..814c22a1dfb6 100644
--- a/pkgs/development/lisp-modules-lite/README.md
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -9,9 +9,83 @@ Completely baffled by Nix? By Lisp? Do you see a bunch of letter spaghetti and w
 
 The worlds of Lisp and Nix are both independently confusing and idiosynratic. It’s a match made in hell.
 
-### Practical example
+<details>
+
+<summary>
+
+### Practical example: easy mode: `nix-shell`
+
+</summary>
+
+If you’re really, utterly confused by how to install anything, but for some magical reason you do have Nix available (wat), this is by far the easiest way to get something working.
+
+Enter the [`nix-shell` example](examples/nix-shell) and run `nix-shell`. Tada: you have `sbcl` available on the command line, and one lisp package preloaded: `alexandria`:
+
+```
+$ cd examples/nix-shell
+$ nix-shell
+[nix-shell:…/nix-shell]$ sbcl
+This is SBCL 2.2.9.nixos, an implementation of ANSI Common Lisp.
+More information about SBCL is available at <http://www.sbcl.org/>.
+
+SBCL is free software, provided as is, with absolutely no warranty.
+It is mostly in the public domain; some portions are provided under
+BSD-style licenses.  See the CREDITS and COPYING files in the
+distribution for more information.
+* (require :asdf)
+("ASDF" "asdf" "UIOP" "uiop")
+* (asdf:load-system :alexandria)
+T
+* (alexandria:iota 10)
+(0 1 2 3 4 5 6 7 8 9)
+*
+```
+
+Add any other packages to `default.nix` as you need them.
+
+If you have flake support (probably you do?), you can also try the [flake develop example](examples/flake-develop).
+
+Either way see their respective READMEs for more info.
+
+To actually build a binary executable you can run later, read on.
+
+</details>
+
+<details>
+
+<summary>
+
+### Practical example: flakes
+
+</summary>
+
+This is the easiest way to start building a binary, in number of actual steps.
+
+Go to the [flake example](examples/flake) and follow the instructions. It’s easy.
 
-For a practical example:
+But, a word of caution: flakes are a layer *on top of Nix*. This is fine as long as it works, but if you really don’t know any Nix at all, it’s yet another thing to learn before you get it.
+
+For some people that’s ideal: they don’t care about the details right now, “just do the easiest thing and get out of my way.” If so then flakes are for you! Also they’re (probably) the future of Nix so it’s a safe bet.
+
+But others, like me, only get confused by layers of abstraction, we’re more “depth first learners”, and seeing yet another thing whose purpose I don’t understand (what problems do flakes solve?) in a language I don’t understand (Nix?) in a paradigm I don’t understand (lazy evaluation?) is far more confusing than a raw low level approach.
+
+Yes, after a month of building my own Lisp-in-Nix implementation, now I understand Nix well enough to understand flakes. And now I love them. But one month ago? No way.
+
+But it really depends on you. Give them a spin, see what sticks.
+
+</details>
+
+<details>
+
+<summary>
+
+### Practical example: “regular Nix”
+
+</summary>
+
+Do you want to avoid flakes? Does your system not support flakes? Do you not know what flakes even are and is everything confusing and do you just want to try *something?!*
+
+Try this:
 
 1. Copy [examples/make-binary](examples/make-binary) to a fresh directory.
 
@@ -58,7 +132,15 @@ Grab the two lines of output, and replace their corresponding lines in the snipp
 
 5. Done. You should have your binary in `result/bin/demo`. Feel free to mess around in the source files and rebuild.
 
-### Nix
+</details>
+
+<details>
+
+<summary>
+
+### Background info (confused? start here)
+
+</summary>
 
 Nix, at its core, is a *programming language* that lets you implement every step of a build system: from fetching the source, to building it, to installing it on your system. There is a huge central repository of many such packages across many programming languages, and their compilers, and tools, etc, all implemented in Nix: that’s “nixpkgs”. It contains e.g. GCC, which lets you build other apps, but it also contains useful functions like `lib.fetchFromGitHub`.
 
@@ -132,7 +214,9 @@ Notable language that *doesn’t* have a package repository: Go. In Go, you spec
 
 (“Vendoring”: including your dependencies in your own project’s repository. Think `git add node_modules`.)
 
-Theoretically, Nix makes package repositories obsolete. Specifically: nixpkgs makes package repositories obsolete. More specifically: nixpkgs *is* a package repository.
+Theoretically, Nix makes package repositories obsolete. Specifically: nixpkgs makes package repositories obsolete. More specifically: nixpkgs *is* a package repository.[^1]
+
+[^1]: Ok *even more specifically*: it’s not a package repository as it doesn’t actually store any actual packages! It just stores a deterministic configuration for how to build those packages. So it’s a... “package recipe repository”? The point is, with Nix, the derivation (= recipe) might as well be the final package itself. Like for a program, the source code might as well be the binary: whether that’s true depends on your perspective and your star sign.
 
 Practically, most x-language-in-Nix ecosystems are bootstrapped by leveraging their respective existing package repositories. It’s easier for both maintainers and users to just copy all of NPM / Pip / ... into nixpkgs. Maintainers don’t need to worry about where to find each project, or when to update it. Users get a familiar environment. “Oh, this is like NPM / Pip / ..., but with different syntax.”
 
@@ -151,6 +235,8 @@ Now, back to this project, lisp-packages-lite...
 
 </details>
 
+</details>
+
 # Nix Packages Lite
 
 Nix-only implementation of a lispDerivation builder, and registry of popular Common Lisp packages.
@@ -161,8 +247,8 @@ This is an experiment to discover what a Lisp-in-Nix system would look like, if
 
 This project has two parts:
 
-1. A lisp derivation builder in Nix ([`default.nix`](default.nix))
-2. A registry of the most commonly used Lisp packages ([`packages.nix`](packages.nix))
+1. A lisp derivation builder in Nix (`lispDerivation`)
+2. A registry of the most commonly used Lisp packages
 
 Together, they offer a "batteries included" build environment for your Lisp project in Nix. This is the same functionality offered by other modules in `nixpkgs`, namely `lispPackages` and `lispPackagesNew`.
 
@@ -419,13 +505,11 @@ To test all packages, see [examples/test-all](examples/test-all).
 ### Important
 
 - Don't clobber existing `buildPhase` etc.
-- Tool to fetch updates from all packages
 
 ### Nice-to-have
 
 - Get all remaining packages’ tests passing.
 - An example showing fasl-only building, no binary
-- Complete the list of "standard mkDerivation args" (dontUnpack, ...)
 - Don’t use `CL_SOURCE_REGISTRY` but use source map files?
 - Don’t clobber existing `CL_SOURCE_REGISTRY`
 - Document how to overwrite a package
@@ -434,6 +518,7 @@ To test all packages, see [examples/test-all](examples/test-all).
 - More lisps
 - Test on Linux
 - integrate with borg? First: decide if this belongs in nixpkgs at all.
+- Check if `lispDerivation` is actually the best name for this function
 
 ### TODO: Fetching updates from source packages
 
diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index fc051c82d0ae..eb28f321d13d 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -159,19 +159,50 @@ with callPackage ./utils.nix {};
       derivArgs = removeAttrs args ["lispDependencies" "lispCheckDependencies" "lispSystem" "_lispDeduplicateMyself"];
       pname = "${b.concatStringsSep "_" lispSystems'}";
 
-      # Add here all "standard" derivation args which we want to make system
-      # dependent, if desired (meaning the user specified them as a function).
+      # Add here all "standard" derivation args which are system
+      # dependent. Meaning these can be either strings as per, or functions, in
+      # which case they will be called with the set of systems enabled for this
+      # derivation. This is used to fix auto deduplication (unioning / joining)
+      # of lisp derivations.
       stdArgs = [
-        # I still don’t understand the difference between these two. Isn’t that
-        # crazy? In all of the internet there isn’t a single “here’s what this
-        # actually is” example. I did find a fifty page github discussion
-        # lamenting the lack of such an explanation. Without anyone ever
-        # actually giving one. Pretty wild.
+        # Standard args that are not phases
         "nativeBuildInputs"
         "buildInputs"
+        "patches"
+        # Am I forgetting anything?
+
+        # All the phases
+        "preUnpack"
+        "unpackPhase"
+        "postUnpack"
+
+        "prePatch"
+        "patchPhase"
+        "postPatch"
+
+        "preConfigure"
+        "configurePhase"
+        "postConfigure"
+
+        "preBuild"
         "buildPhase"
+        "postBuild"
+
+        "preCheck"
+        "checkPhase"
+        "postCheck"
+
+        "preInstall"
         "installPhase"
-        "patches"
+        "postInstall"
+
+        "preFixup"
+        "fixupPhase"
+        "postFixup"
+
+        "preDist"
+        "distPhase"
+        "postDist"
       ];
       localizedArgs = a.mapAttrs (_: callIfFunc lispSystems') (optionalKeys stdArgs args);
 
@@ -268,18 +299,31 @@ with callPackage ./utils.nix {};
         # TODO: How to combine this with user supplied args? What’s the expected
         # UX?
         buildPhase = ''
+          runHook preBuild
+
           # Import current package from PWD
           export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
-          env | grep CL_SOURCE_REGISTRY
+          echo "Build CL_SOURCE_REGISTRY: $CL_SOURCE_REGISTRY"
           ${callLisp lisp (asdfOpScript lispBuildOp pname lispSystems')}
+
+          runHook postBuild
         '';
         installPhase = ''
+          runHook preInstall
+
           cp -R "." "$out"
+
+          runHook postInstall
         '';
         checkPhase = ''
+          runHook preCheck
+
           # Import current package from PWD
           export CL_SOURCE_REGISTRY="$PWD''${CL_SOURCE_REGISTRY:+:$CL_SOURCE_REGISTRY}"
+          echo "Check CL_SOURCE_REGISTRY: $CL_SOURCE_REGISTRY"
           ${callLisp lisp (asdfOpScript "test-system" pname _lispOrigSystems)}
+
+          runHook postCheck
         '';
       } // localizedArgs // (a.optionalAttrs (length allDepsDerivs > 0) {
         # It looks like this is instantiated for every single derivation
@@ -406,33 +450,27 @@ with callPackage ./utils.nix {};
     lispCheckDependencies = [ prove ];
   }) {};
 
-  inherit (callPackage ({
-    alexandria
-    , babel
-    , trivial-features
-    , trivial-gray-streams
-    , hu_dwim_stefil
-  }:
-  lispMultiDerivation {
-    src = pkgs.fetchFromGitHub {
-      name = "babel-src";
-      owner = "cl-babel";
-      repo = "babel";
-      rev = "f892d0587c7f3a1e6c0899425921b48008c29ee3";
-      sha256 = "sha256-U2E8u3ZWgH9eG4SV/t9CE1dUpcthuQMXgno/W1Ow2RE=";
-    };
-
-    systems = {
-      babel = {
-        lispDependencies = [ alexandria trivial-features ];
-        lispCheckDependencies = [ hu_dwim_stefil ];
+  inherit (callPackage (self: with self;
+    lispMultiDerivation {
+      src = pkgs.fetchFromGitHub {
+        name = "babel-src";
+        owner = "cl-babel";
+        repo = "babel";
+        rev = "f892d0587c7f3a1e6c0899425921b48008c29ee3";
+        sha256 = "sha256-U2E8u3ZWgH9eG4SV/t9CE1dUpcthuQMXgno/W1Ow2RE=";
       };
-      babel-streams = {
-        lispDependencies = [ alexandria babel trivial-gray-streams ];
-        lispCheckDependencies = [ hu_dwim_stefil ];
+
+      systems = {
+        babel = {
+          lispDependencies = [ alexandria trivial-features ];
+          lispCheckDependencies = [ hu_dwim_stefil ];
+        };
+        babel-streams = {
+          lispDependencies = [ alexandria babel trivial-gray-streams ];
+          lispCheckDependencies = [ hu_dwim_stefil ];
+        };
       };
-    };
-  }) {}) babel babel-streams;
+    }) {}) babel babel-streams;
 
   blackbird = callPackage (self: with self; lispDerivation {
     lispSystem = "blackbird";
@@ -507,6 +545,69 @@ with callPackage ./utils.nix {};
     sha256 = "sha256-DfqbKCuK4oTh1qrKHdOCdWhcdUrT5YFSfUK4sbwd9ks=";
   })) {};
 
+  inherit (callPackage (self: with self; lispMultiDerivation {
+    src = pkgs.fetchFromGitHub {
+      name = "coalton-src";
+      repo = "coalton";
+      owner = "coalton-lang";
+      rev = "ae5a11a76a2ca2060499cf3fba22361cbe8d39a8";
+      sha256 = "FkEJdR+q+gRss2CrTBN90JnzvPWcHGc2KhLOaMOgW24=";
+    };
+    systems = {
+      coalton = {
+        lispDependencies = [
+          alexandria
+          trivia
+          fset
+          float-features
+          split-sequence
+          trivial-garbage
+        ];
+        lispCheckDependencies = [
+          fiasco
+          coalton-examples
+        ];
+      };
+      coalton-examples = {
+        lispSystems = [
+          "coalton-json"
+          "quil-coalton"
+          "small-coalton-programs"
+          "thih-coalton"
+        ];
+        lispDependencies = [ coalton json-streams ];
+        lispCheckDependencies = [ fiasco ];
+      };
+      coalton-benchmarks = {
+        lispSystem = "coalton/benchmarks";
+        lispDependencies = [
+          coalton
+          trivial-benchmark
+          yason
+        ];
+      };
+      coalton-doc = {
+        lispSystem = "coalton/doc";
+        lispDependencies = [
+          coalton
+          html-entities
+          yason
+        ];
+      };
+    };
+    preBuild = let
+      testDirectories = [
+        "$PWD/examples/coalton-json"
+        "$PWD/examples/quil-coalton"
+        "$PWD/examples/small-coalton-programs"
+        "$PWD/examples/thih"
+      ];
+      testPaths = b.concatStringsSep ":" testDirectories;
+    in ''
+      export CL_SOURCE_REGISTRY="${testPaths}:$CL_SOURCE_REGISTRY"
+    '';
+  }) {}) coalton coalton-benchmarks coalton-doc coalton-examples;
+
   circular-streams = callPackage (self: with self; lispDerivation {
     lispSystem = "circular-streams";
     src = pkgs.fetchFromGitHub {
@@ -799,6 +900,14 @@ with callPackage ./utils.nix {};
     };
   }) {}) cl-ppcre cl-ppcre-unicode;
 
+  cl-quickcheck = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitHub {
+    owner = "mcandre";
+    repo = "cl-quickcheck";
+    name = "cl-quickcheck-src";
+    rev = "a76e360f0ead6809269b06221492fb7b3bfc8169";
+    sha256 = "wCzt4zfwsB28sgZFJ/HWtjODE1a9+9/wmG3TCdvq3jE=";
+  })) {};
+
   cl-speedy-queue = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitHub {
     name = "cl-speedy-queue-src";
     owner = "zkat";
@@ -1141,17 +1250,27 @@ with callPackage ./utils.nix {};
 
   fare-utils = callPackage (self: with self; lispDerivation {
     lispSystem = "fare-utils";
-    # While the PR to fix the test .asd is pending, point at my fork
     src = pkgs.fetchFromGitHub {
       name = "fare-utils-src";
-      owner = "hraban";
+      owner = "fare";
       repo = "fare-utils";
-      rev = "8bf19331fc541e4fb40b55ae9747d774eb427828";
-      sha256 = "sha256-Eye1XJUNWhptVlkukrwVmYL9dKpyrn8PJEdMDPntYzw=";
+      rev = "1a4f345d7911b403d07a5f300e6006ce3efa4047";
+      sha256 = "CTCYiXb5uy+QQBhkkDJEowax41rly677BSfLfpHX9vk=";
     };
+    preCheck = ''
+      export CL_SOURCE_REGISTRY="$PWD/test:$CL_SOURCE_REGISTRY"
+    '';
     lispCheckDependencies = [ hu_dwim_stefil ];
   }) {};
 
+  fiasco = callPackage (self: with self; lispify [ alexandria trivial-gray-streams ] (pkgs.fetchFromGitHub {
+    name = "fiasco-src";
+    owner = "capitaomorte";
+    repo = "fiasco";
+    rev = "bb47d2fef4eb24cc16badc1c9a73d73c3a7e18f5";
+    sha256 = "XB0VGAIkmoVf7PSt1wgIDYJRGu36uj/8XgGIU/AUEc0=";
+  })) {};
+
   fiveam = callPackage (self: with self; lispify [ alexandria asdf-flv trivial-backtrace ] (pkgs.fetchFromGitHub {
     name = "fiveam-src";
     owner = "lispci";
@@ -1160,6 +1279,19 @@ with callPackage ./utils.nix {};
     sha256 = "sha256-ktwyRdDG3Z0KOnM0C8lbq7ZAZVqozTbwkiUsWuktsBI=";
   })) {};
 
+  float-features = callPackage (self: with self; lispDerivation {
+    lispSystem = "float-features";
+    src = pkgs.fetchFromGitHub {
+      name = "float-features-src";
+      repo = "float-features";
+      owner = "Shinmera";
+      rev = "d324a09bf4a78983efbdd18bd08bd54fd84c899b";
+      sha256 = "KCJbLV8Whu7fzlzpfPyz3x42xC9EMJWvdSagl9ZlGuA=";
+    };
+    lispDependencies = [ documentation-utils ];
+    lispCheckDependencies = [ parachute ];
+  }) {};
+
   flexi-streams = callPackage (self: with self; lispify [ trivial-gray-streams ] (pkgs.fetchFromGitHub {
     name = "flexi-streams-src";
     owner = "edicl";
@@ -1196,13 +1328,6 @@ with callPackage ./utils.nix {};
     sha256 = "sha256-bXxeNNnFsGbgP/any8rR3xBvHE9Rb4foVfrdQRHroxo=";
   })) {};
 
-  html-encode = callPackage (self: with self; lispify [ ] (pkgs.fetchzip rec {
-    pname = "html-encode-src";
-    version = "1.2";
-    url = "http://beta.quicklisp.org/orphans/html-encode-${version}.tgz";
-    sha256 = "sha256-qw2CstJIDteQC4N1eQEsD9+HRm1i9GP/XjjIZXtZr/k=";
-  })) {};
-
   http-body = callPackage (self: with self; lispDerivation {
     lispSystem = "http-body";
     src = pkgs.fetchFromGitHub {
@@ -1231,6 +1356,25 @@ with callPackage ./utils.nix {};
     ];
   }) {};
 
+  html-encode = callPackage (self: with self; lispify [ ] (pkgs.fetchzip rec {
+    pname = "html-encode-src";
+    version = "1.2";
+    url = "http://beta.quicklisp.org/orphans/html-encode-${version}.tgz";
+    sha256 = "sha256-qw2CstJIDteQC4N1eQEsD9+HRm1i9GP/XjjIZXtZr/k=";
+  })) {};
+
+  html-entities = callPackage (self: with self; lispDerivation {
+    lispSystem = "html-entities";
+    src = pkgs.fetchFromGitHub {
+      owner = "BnMcGn";
+      repo = "html-entities";
+      rev = "4af018048e891f41d77e7d680ed3aeb639e1eedb";
+      sha256 = "2dkxvAPlweCb34Yyp9oySbF4bgFFF0v8CTpu46ihXqw=";
+    };
+    lispDependencies = [ cl-ppcre ];
+    lispCheckDependencies = [ fiveam ];
+  }) {};
+
   hu_dwim_asdf = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitHub {
     name = "hu.dwim.asdf-src";
     owner = "hu-dwim";
@@ -1344,6 +1488,18 @@ with callPackage ./utils.nix {};
     sha256 = "sha256-giEXCF+9q5fcCmE3Q6NDCq+rV6+qcglArJdf9q5D1FA=";
   })) {};
 
+  json-streams = callPackage (self: with self; lispDerivation {
+    src = pkgs.fetchFromGitHub {
+      owner = "rotatef";
+      repo = "json-streams";
+      name = "json-streams-src";
+      rev = "5da012e8133affbf75024e7500feb37394690752";
+      sha256 = "gtI+OMlqppGHRpAoPMC/j16NGkKmTdfGwQTUGMQZKjI=";
+    };
+    lispSystem = "json-streams";
+    lispCheckDependencies = [ cl-quickcheck flexi-streams ];
+  }) {};
+
   puri = callPackage (self: with self; lispDerivation {
     lispSystem = "puri";
     src = pkgs.fetchFromGitLab {
@@ -1930,6 +2086,14 @@ with callPackage ./utils.nix {};
     sha256 = "sha256-RKNfjk5IrZSSOyc13VnR9GQ7mHj3IEWzizKmjVeHVu4=";
   })) {};
 
+  trivial-benchmark = callPackage (self: with self; lispify [ alexandria ] (pkgs.fetchFromGitHub {
+    name = "trivial-benchmark-src";
+    owner = "Shinmera";
+    repo = "trivial-benchmark";
+    rev = "7d132c3d8d937bc17d3ae1fa5872cc069629e2a2";
+    sha256 = "CY0qZyxs+x3YQAUVXVrYtwqwgvtbTi8dRt2FPeUbF9k=";
+  })) {};
+
   trivial-cltl2 = callPackage (self: with self; lispDerivation {
     lispSystem = "trivial-cltl2";
     src = pkgs.fetchFromGitHub {
@@ -2100,4 +2264,12 @@ with callPackage ./utils.nix {};
     lispSystem = "xsubseq";
     lispCheckDependencies = [ prove ];
   }) {};
+
+  yason = callPackage (self: with self; lispify [ alexandria trivial-gray-streams ] (pkgs.fetchFromGitHub {
+    name = "yason-src";
+    owner = "phmarek";
+    repo = "yason";
+    rev = "826ea4f51f148cdd3065727fcc9f84960f2e0b2c";
+    sha256 = "bG2g7V4yv83hW3fTJcPUdcb1UB+JcVg3wCmHHyaUBBI=";
+  })) {};
 })
diff --git a/pkgs/development/lisp-modules-lite/examples/flake-develop/.envrc b/pkgs/development/lisp-modules-lite/examples/flake-develop/.envrc
new file mode 100644
index 000000000000..3550a30f2de3
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake-develop/.envrc
@@ -0,0 +1 @@
+use flake
diff --git a/pkgs/development/lisp-modules-lite/examples/flake-develop/README.md b/pkgs/development/lisp-modules-lite/examples/flake-develop/README.md
new file mode 100644
index 000000000000..921d2ca7ba06
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake-develop/README.md
@@ -0,0 +1,24 @@
+# `nix develop` support for lispPackagesLite (flakes)
+
+Copy this directory to another folder (including the `.envrc` file) and run:
+
+```
+nix develop
+```
+
+Don’t run that inside this nixpkgs folder, unless you like waiting.
+
+If you have [direnv](https://direnv.net/) installed, just enter the directory
+and it should automatically load it for you.
+
+Now you can run SBCL with alexandria on the path:
+
+```
+sbcl --script <<EOF
+(require :asdf)
+(asdf:load-system :alexandria)
+(print (alexandria:iota 3))
+EOF
+```
+
+You could also for example run `emacs` from this shell to have access to SBCL from within it.
diff --git a/pkgs/development/lisp-modules-lite/examples/flake-develop/flake.nix b/pkgs/development/lisp-modules-lite/examples/flake-develop/flake.nix
new file mode 100644
index 000000000000..429c6d09ccb9
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/flake-develop/flake.nix
@@ -0,0 +1,26 @@
+{
+  description = "Nix develop shell using lispPackagesLite";
+  inputs = {
+    flake-utils.url = "github:numtide/flake-utils";
+    hly-nixpkgs.url = "github:hraban/nixpkgs/feat/lisp-packages-lite";
+  };
+  outputs = {
+    self, nixpkgs, hly-nixpkgs, flake-utils
+  }:
+    flake-utils.lib.eachDefaultSystem (system:
+      let
+        pkgs = import nixpkgs { inherit system; };
+        inherit (pkgs.callPackage hly-nixpkgs {}) lispPackagesLite;
+      in
+      with lispPackagesLite;
+      {
+        devShells = {
+          default = lispDerivation {
+            src = ./.;
+            lispSystem = "dev";
+            lispDependencies = [ alexandria ];
+            buildInputs = [ pkgs.sbcl ];
+          };
+        };
+      });
+  }
diff --git a/pkgs/development/lisp-modules-lite/examples/flake/default.nix b/pkgs/development/lisp-modules-lite/examples/flake/default.nix
deleted file mode 100644
index f4a8d08cb1df..000000000000
--- a/pkgs/development/lisp-modules-lite/examples/flake/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ pkgs ? import ../../../../.. {} }:
-
-with pkgs.lispPackagesLite;
-lispDerivation {
-  # Added a bunch of unnecessary deps to see how this system handles
-  # deduplication
-  lispDependencies = [ alexandria arrow-macros cl-async cl-async-ssl ];
-  lispSystem = "demo";
-  version = "0.0.1";
-  src = pkgs.lib.cleanSource ./.;
-  # Binary is automatically built using ASDF’s :build-operation "program-op"
-  installPhase = ''
-    mkdir -p "$out/bin"
-    cp dist/demo "$out/bin/"
-  '';
-}
diff --git a/pkgs/development/lisp-modules-lite/examples/nix-shell/.envrc b/pkgs/development/lisp-modules-lite/examples/nix-shell/.envrc
new file mode 100644
index 000000000000..1d953f4bd735
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/nix-shell/.envrc
@@ -0,0 +1 @@
+use nix
diff --git a/pkgs/development/lisp-modules-lite/examples/nix-shell/README.md b/pkgs/development/lisp-modules-lite/examples/nix-shell/README.md
new file mode 100644
index 000000000000..ea1453a22ba0
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/nix-shell/README.md
@@ -0,0 +1,22 @@
+# nix-shell support for lispPackagesLite
+
+Enter this directory and run:
+
+```
+nix-shell
+```
+
+If you have [direnv](https://direnv.net/) installed, just enter the directory
+and it should automatically load it for you.
+
+Now you can run SBCL with alexandria on the path:
+
+```
+sbcl --script <<EOF
+(require :asdf)
+(asdf:load-system :alexandria)
+(print (alexandria:iota 3))
+EOF
+```
+
+You could also for example run `emacs` from this shell to have access to SBCL from within it.
diff --git a/pkgs/development/lisp-modules-lite/examples/nix-shell/default.nix b/pkgs/development/lisp-modules-lite/examples/nix-shell/default.nix
new file mode 100644
index 000000000000..94ca03c4ffd8
--- /dev/null
+++ b/pkgs/development/lisp-modules-lite/examples/nix-shell/default.nix
@@ -0,0 +1,10 @@
+{ pkgs ? import ../../../../.. {} }:
+
+with pkgs.lispPackagesLite;
+
+lispDerivation {
+  src = ./.;
+  lispSystem = "dev";
+  lispDependencies = [ alexandria ];
+  buildInputs = [ pkgs.sbcl ];
+}
