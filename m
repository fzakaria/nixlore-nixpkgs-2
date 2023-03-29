From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "Merge pull request #223606 from superherointj/reason-native-qcheck-rely-remove"
Date: Wed, 29 Mar 2023 21:09:00 +0000
Message-ID: <223793.patch.beb40efa69dc@nixpkgs.nixlore.dev>
In-Reply-To: <223793@nixpkgs.nixlore.dev>
References: <223793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223793/commits/beb40efa69dcfbfe0a1f7f19ecf5e6732f1e73d7
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0ffeb65186b6561a0247bf5109f0bbfe33809e01, reversing
changes made to d6054a9d719cbb2a4739c3bd020c80641694f937.
---
 .../ocaml-modules/reason-native/default.nix   |  1 +
 .../reason-native/qcheck-rely.nix             | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix

diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
index d54a1fd1322b..d20f994b832d 100644
--- a/pkgs/development/ocaml-modules/reason-native/default.nix
+++ b/pkgs/development/ocaml-modules/reason-native/default.nix
@@ -36,6 +36,7 @@ in
     fp = generic ./fp.nix;
     pastel = generic ./pastel.nix;
     pastel-console = generic ./pastel-console.nix;
+    qcheck-rely = generic ./qcheck-rely.nix;
     refmterr = generic ./refmterr.nix;
     rely = generic ./rely.nix;
     rely-junit-reporter = generic ./rely-junit-reporter.nix;
diff --git a/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix b/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix
new file mode 100644
index 000000000000..1250dc2d3a71
--- /dev/null
+++ b/pkgs/development/ocaml-modules/reason-native/qcheck-rely.nix
@@ -0,0 +1,21 @@
+{ qcheck-core, reason, console, rely, ... }:
+
+{
+  pname = "qcheck-rely";
+
+  nativeBuildInputs = [
+    reason
+  ];
+
+  propagatedBuildInputs = [
+    qcheck-core
+    console
+    rely
+  ];
+
+  meta = {
+    description = "A library containing custom Rely matchers allowing for easily using QCheck with Rely. QCheck is a 'QuickCheck inspired property-based testing for OCaml, and combinators to generate random values to run tests on'";
+    downloadPage = "https://github.com/reasonml/reason-native/tree/master/src/qcheck-rely";
+    broken = true;
+  };
+}
