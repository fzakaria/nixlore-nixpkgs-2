From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reason-native: refactor into individual packages
Date: Sat, 19 Jun 2021 18:53:05 +0000
Message-ID: <127488.patch.99d242c52258@nixpkgs.nixlore.dev>
In-Reply-To: <127488@nixpkgs.nixlore.dev>
References: <127488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127488/commits/99d242c52258aeca0853955c9469b51f72f67dd5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/reason-native/cli.nix       | 11 -----
 .../ocaml-modules/reason-native/console.nix   | 12 +++--
 .../ocaml-modules/reason-native/default.nix   | 43 -----------------
 .../ocaml-modules/reason-native/dir.nix       | 12 +++--
 .../reason-native/file-context-printer.nix    | 12 +++--
 .../ocaml-modules/reason-native/fp.nix        | 10 ++--
 .../reason-native/pastel-console.nix          | 14 +++---
 .../ocaml-modules/reason-native/pastel.nix    | 10 ++--
 .../reason-native/qcheck-rely.nix             | 20 --------
 .../ocaml-modules/reason-native/refmterr.nix  | 12 +++--
 .../reason-native/rely-junit-reporter.nix     | 14 +++---
 .../reason-native/rely-qcheck.nix             | 22 +++++++++
 .../ocaml-modules/reason-native/rely.nix      | 48 ++++++++++++-------
 .../ocaml-modules/reason-native/shared.nix    | 22 +++++++++
 .../reason-native/tests/console/default.nix   |  4 +-
 pkgs/top-level/ocaml-packages.nix             | 11 ++++-
 16 files changed, 142 insertions(+), 135 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/reason-native/cli.nix
 delete mode 100644 pkgs/development/ocaml-modules/reason-native/default.nix
 delete mode 100644 pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix
 create mode 100644 pkgs/development/ocaml-modules/reason-native/rely-qcheck.nix
 create mode 100644 pkgs/development/ocaml-modules/reason-native/shared.nix

diff --git a/pkgs/development/ocaml-modules/reason-native/cli.nix b/pkgs/development/ocaml-modules/reason-native/cli.nix
deleted file mode 100644
index 1a4c020dc352..000000000000
--- a/pkgs/development/ocaml-modules/reason-native/cli.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ re, reason, pastel, ... }:
-
-{
-  pname = "cli";
-
-  buildInputs = [
-    re
-    reason
-    pastel
-  ];
-}
diff --git a/pkgs/development/ocaml-modules/reason-native/console.nix b/pkgs/development/ocaml-modules/reason-native/console.nix
index c11c12b46730..c8c22eec94c7 100644
--- a/pkgs/development/ocaml-modules/reason-native/console.nix
+++ b/pkgs/development/ocaml-modules/reason-native/console.nix
@@ -1,6 +1,8 @@
-{ buildDunePackage, callPackage, reason, console, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, callPackage, reason, reason-native-console, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "console";
 
   buildInputs = [
@@ -9,13 +11,13 @@
 
   passthru.tests = {
     console = callPackage ./tests/console {
-      inherit buildDunePackage reason console;
+      inherit buildDunePackage reason reason-native-console;
     };
   };
 
-  meta = {
+  meta = shared.meta // {
     description = "A library providing a web-influenced polymorphic console API for native Console.log(anything) with runtime printing";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/console";
     homepage = "https://reason-native.com/docs/console/";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
deleted file mode 100644
index f65aa5159b9d..000000000000
--- a/pkgs/development/ocaml-modules/reason-native/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ newScope, lib, fetchFromGitHub, callPackage, buildDunePackage, atdgen, junit, qcheck-core, re, reason, reason-native }:
-
-let
-  generic = (somePath:
-    let
-      prepkg = import somePath {
-        inherit callPackage cli buildDunePackage atdgen junit qcheck-core re reason;
-        inherit (reason-native) console file-context-printer fp pastel rely;
-      };
-    in
-      buildDunePackage
-        ({
-          version = "2021-16-16-aec0ac6";
-          src = fetchFromGitHub {
-            owner = "reasonml";
-            repo = "reason-native";
-            rev = "aec0ac681be7211b4d092262281689c46deb63e1";
-            sha256 = "sha256-QoyI50MBY3RJBmM1y90n7oXrLmHe0CQxKojv+7YbegE=";
-          };
-          useDune2 = true;
-          meta = with lib; {
-            description = "Libraries for building and testing native Reason programs";
-            downloadPage = "https://github.com/reasonml/reason-native";
-            homepage = "https://reason-native.com/";
-            license = licenses.mit;
-            maintainers = with maintainers; [ superherointj ];
-          } // (prepkg.meta or {});
-        } // prepkg)
-  );
-  cli = generic ./cli.nix; # Used only by Rely.
-in
-  lib.makeScope newScope (self: with self; {
-    console = generic ./console.nix;
-    dir = generic ./dir.nix;
-    file-context-printer = generic ./file-context-printer.nix;
-    fp = generic ./fp.nix;
-    pastel = generic ./pastel.nix;
-    pastel-console = generic ./pastel-console.nix;
-    qcheck-rely = generic ./qcheck-rely.nix;
-    refmterr = generic ./refmterr.nix;
-    rely = generic ./rely.nix;
-    rely-junit-reporter = generic ./rely-junit-reporter.nix;
-  })
diff --git a/pkgs/development/ocaml-modules/reason-native/dir.nix b/pkgs/development/ocaml-modules/reason-native/dir.nix
index e6eb9c0c403f..3033e29aba4b 100644
--- a/pkgs/development/ocaml-modules/reason-native/dir.nix
+++ b/pkgs/development/ocaml-modules/reason-native/dir.nix
@@ -1,6 +1,8 @@
-{ reason, fp, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, reason, reason-native-fp, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "dir";
 
   buildInputs = [
@@ -8,11 +10,11 @@
   ];
 
   propagatedBuildInputs = [
-    fp
+    reason-native-fp
   ];
 
-  meta = {
+  meta = shared.meta // {
     description = "A library that provides a consistent API for common system, user and application directories consistently on all platforms";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/dir";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/file-context-printer.nix b/pkgs/development/ocaml-modules/reason-native/file-context-printer.nix
index 749e727feeca..ee29d84ed066 100644
--- a/pkgs/development/ocaml-modules/reason-native/file-context-printer.nix
+++ b/pkgs/development/ocaml-modules/reason-native/file-context-printer.nix
@@ -1,6 +1,8 @@
-{ reason, re, pastel, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, reason, re, reason-native-pastel, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "file-context-printer";
 
   buildInputs = [
@@ -9,12 +11,12 @@
 
   propagatedBuildInputs = [
     re
-    pastel
+    reason-native-pastel
   ];
 
-  meta = {
+  meta = shared.meta //{
     description = "Utility for displaying snippets of files on the command line";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/file-context-printer";
     homepage = "https://reason-native.com/docs/file-context-printer/";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/fp.nix b/pkgs/development/ocaml-modules/reason-native/fp.nix
index ae6ae50705d5..c20571f3be5d 100644
--- a/pkgs/development/ocaml-modules/reason-native/fp.nix
+++ b/pkgs/development/ocaml-modules/reason-native/fp.nix
@@ -1,14 +1,16 @@
-{ reason, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, reason, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "fp";
 
   buildInputs = [
     reason
   ];
 
-  meta = {
+  meta = shared.meta // {
     description = "A library for creating and operating on file paths consistently on multiple platforms";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/fp";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/pastel-console.nix b/pkgs/development/ocaml-modules/reason-native/pastel-console.nix
index f1d2c7cc7264..5d5b77a76d20 100644
--- a/pkgs/development/ocaml-modules/reason-native/pastel-console.nix
+++ b/pkgs/development/ocaml-modules/reason-native/pastel-console.nix
@@ -1,6 +1,8 @@
-{ reason, console, pastel, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, reason, reason-native-console, reason-native-pastel, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "pastel-console";
 
   buildInputs = [
@@ -8,13 +10,13 @@
   ];
 
   propagatedBuildInputs = [
-    console
-    pastel
+    reason-native-console
+    reason-native-pastel
   ];
 
-  meta = {
+  meta = shared.meta // {
     description = "Small library for pretty coloring to Console output";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/pastel-console";
     homepage = "https://reason-native.com/docs/pastel/console";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/pastel.nix b/pkgs/development/ocaml-modules/reason-native/pastel.nix
index a5abc4e219c5..32ddbbf6106a 100644
--- a/pkgs/development/ocaml-modules/reason-native/pastel.nix
+++ b/pkgs/development/ocaml-modules/reason-native/pastel.nix
@@ -1,6 +1,8 @@
-{ reason, re, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, reason, re, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "pastel";
 
   minimalOCamlVersion = "4.05";
@@ -12,9 +14,9 @@
     re
   ];
 
-  meta = {
+  meta = shared.meta // {
     description = "A text formatting library that harnesses Reason JSX to provide intuitive terminal output. Like React but for CLI";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/pastel";
     homepage = "https://reason-native.com/docs/pastel/";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix b/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix
deleted file mode 100644
index a3d297b4f5a5..000000000000
--- a/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ qcheck-core, reason, console, rely, ... }:
-
-{
-  pname = "qcheck-rely";
-
-  buildInputs = [
-    reason
-  ];
-
-  propagatedBuildInputs = [
-    qcheck-core
-    console
-    rely
-  ];
-
-  meta = {
-    description = "A library containing custom Rely matchers allowing for easily using QCheck with Rely. QCheck is a 'QuickCheck inspired property-based testing for OCaml, and combinators to generate random values to run tests on'";
-    downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/qcheck-rely";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/reason-native/refmterr.nix b/pkgs/development/ocaml-modules/reason-native/refmterr.nix
index 9b14d4a8ba31..f477b014f44c 100644
--- a/pkgs/development/ocaml-modules/reason-native/refmterr.nix
+++ b/pkgs/development/ocaml-modules/reason-native/refmterr.nix
@@ -1,6 +1,8 @@
-{ atdgen, re, reason, pastel, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, atdgen, re, reason, reason-native-pastel, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "refmterr";
 
   buildInputs = [
@@ -10,12 +12,12 @@
   propagatedBuildInputs = [
     atdgen
     re
-    pastel
+    reason-native-pastel
   ];
 
-  meta = {
+  meta = shared.meta // {
     description = "An error formatter tool for Reason and OCaml. Takes raw error output from compiler and converts to pretty output";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/refmterr";
     homepage = "https://reason-native.com/docs/refmterr/";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix b/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix
index 6e8b41bbd1c4..0e8edcf00f33 100644
--- a/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix
+++ b/pkgs/development/ocaml-modules/reason-native/rely-junit-reporter.nix
@@ -1,6 +1,8 @@
-{ atdgen, junit, re, reason, pastel, rely, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, atdgen, junit, re, reason, reason-native-pastel, reason-native-rely, ... }:
 
-{
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
   pname = "rely-junit-reporter";
 
   buildInputs = [
@@ -11,13 +13,13 @@
   propagatedBuildInputs = [
     junit
     re
-    pastel
-    rely
+    reason-native-pastel
+    reason-native-rely
   ];
 
-  meta = {
+  meta = shared.meta //{
     description = "A tool providing JUnit Reporter for Rely Testing Framework";
     downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/rely-junit-reporter";
     homepage = "https://reason-native.com/docs/rely/";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/rely-qcheck.nix b/pkgs/development/ocaml-modules/reason-native/rely-qcheck.nix
new file mode 100644
index 000000000000..d08ebe81432f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/reason-native/rely-qcheck.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, buildDunePackage, qcheck-core, reason, reason-native-console,   reason-native-rely, ... }:
+
+let shared = import ./shared.nix { inherit lib fetchFromGitHub; }; in
+
+buildDunePackage (shared // {
+  pname = "qcheck-rely";
+
+  buildInputs = [
+    reason
+  ];
+
+  propagatedBuildInputs = [
+    qcheck-core
+    reason-native-console
+    reason-native-rely
+  ];
+
+  meta = shared.meta // {
+    description = "A library containing custom Rely matchers allowing for easily using QCheck with Rely. QCheck is a 'QuickCheck inspired property-based testing for OCaml, and combinators to generate random values to run tests on'";
+    downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/qcheck-rely";
+  };
+})
diff --git a/pkgs/development/ocaml-modules/reason-native/rely.nix b/pkgs/development/ocaml-modules/reason-native/rely.nix
index a2230426bec1..07f484566400 100644
--- a/pkgs/development/ocaml-modules/reason-native/rely.nix
+++ b/pkgs/development/ocaml-modules/reason-native/rely.nix
@@ -1,22 +1,34 @@
-{ re, reason, cli, file-context-printer, pastel, ... }:
+{ lib, fetchFromGitHub, buildDunePackage, re, reason, reason-native-file-context-printer, reason-native-pastel, ... }:
 
-{
-  pname = "rely";
+let
+  shared = import ./shared.nix { inherit lib fetchFromGitHub; };
+  cli = buildDunePackage (shared // {
+    pname = "cli";
 
-  buildInputs = [
-    reason
-  ];
+    buildInputs = [
+      re
+      reason
+      reason-native-pastel
+    ];
+  });
+in
+  buildDunePackage (shared // {
+    pname = "rely";
 
-  propagatedBuildInputs = [
-    re
-    cli
-    file-context-printer
-    pastel
-  ];
+    buildInputs = [
+      reason
+    ];
 
-  meta = {
-    description = "A Jest-inspired testing framework for native OCaml/Reason";
-    downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/rely";
-    homepage = "https://reason-native.com/docs/rely/";
-  };
-}
+    propagatedBuildInputs = [
+      re
+      cli
+      reason-native-file-context-printer
+      reason-native-pastel
+    ];
+
+    meta = shared.meta //{
+      description = "A Jest-inspired testing framework for native OCaml/Reason";
+      downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/rely";
+      homepage = "https://reason-native.com/docs/rely/";
+    };
+  })
diff --git a/pkgs/development/ocaml-modules/reason-native/shared.nix b/pkgs/development/ocaml-modules/reason-native/shared.nix
new file mode 100644
index 000000000000..5c5facea4163
--- /dev/null
+++ b/pkgs/development/ocaml-modules/reason-native/shared.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub }:
+
+{
+  version = "2021-16-16-aec0ac6";
+
+  src = fetchFromGitHub {
+    owner = "reasonml";
+    repo = "reason-native";
+    rev = "aec0ac681be7211b4d092262281689c46deb63e1";
+    sha256 = "sha256-QoyI50MBY3RJBmM1y90n7oXrLmHe0CQxKojv+7YbegE=";
+  };
+
+  useDune2 = true;
+
+  meta = with lib; {
+    description = "Libraries for building and testing native Reason programs";
+    downloadPage = "https://github.com/reasonml/reason-native";
+    homepage = "https://reason-native.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix b/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
index e1a995d33c5c..3359d6ea787f 100644
--- a/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
+++ b/pkgs/development/ocaml-modules/reason-native/tests/console/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, reason, console }:
+{ lib, buildDunePackage, reason, reason-native-console }:
 
 buildDunePackage rec {
   pname = "console-test";
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   buildInputs = [
     reason
-    console
+    reason-native-console
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5a6f426b8361..84eb2c411c5e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1148,7 +1148,16 @@ let
 
     reason = callPackage ../development/compilers/reason { };
 
-    reason-native = lib.recurseIntoAttrs (callPackage ../development/ocaml-modules/reason-native { });
+    reason-native-console = callPackage ../development/ocaml-modules/reason-native/console.nix { };
+    reason-native-dir = callPackage ../development/ocaml-modules/reason-native/dir.nix { };
+    reason-native-file-context-printer = callPackage ../development/ocaml-modules/reason-native/file-context-printer.nix { };
+    reason-native-fp = callPackage ../development/ocaml-modules/reason-native/fp.nix { };
+    reason-native-pastel = callPackage ../development/ocaml-modules/reason-native/pastel.nix { };
+    reason-native-pastel-console = callPackage ../development/ocaml-modules/reason-native/pastel-console.nix { };
+    reason-native-refmterr = callPackage ../development/ocaml-modules/reason-native/refmterr.nix { };
+    reason-native-rely = callPackage ../development/ocaml-modules/reason-native/rely.nix { };
+    reason-native-rely-junit-reporter = callPackage ../development/ocaml-modules/reason-native/rely-junit-reporter.nix { };
+    reason-native-rely-qcheck = callPackage ../development/ocaml-modules/reason-native/rely-qcheck.nix { };
 
     rope = callPackage ../development/ocaml-modules/rope { };
 
