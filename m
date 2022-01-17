From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronn: make manpages reproducible
Date: Mon, 17 Jan 2022 11:24:26 +0000
Message-ID: <155363.patch.0df6b5ecb817@nixpkgs.nixlore.dev>
In-Reply-To: <155363@nixpkgs.nixlore.dev>
References: <155363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155363/commits/0df6b5ecb8173818a042a1bc840b5805a7ee6ee9
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ronn`'s dependency `rdiscount` uses a randomized mangle routine for
certain strings like the email address. As a result, `ronn`'s outputs
are not always reproducible; this particularly affects the HTML output.

This commit disables the randomized mangling in favor of a deterministic
approach. `rdiscount` has builtin support for this through the
`DEBIAN_GLITCH` flag.

Unfortunately, setting `buildFlags = [ "-DDEBIAN_GLITCH=1" ]` isn't
properly propagated to the (r)discount C code. Therefore, the commit
patches the source to achieve the same result.

Also adds a test to make sure the HTML output is in fact reproducible.
---
 pkgs/development/tools/ronn/default.nix       |  4 ++-
 pkgs/development/tools/ronn/gemset.nix        |  5 ++++
 .../tools/ronn/test-reproducible-html.nix     | 30 +++++++++++++++++++
 3 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/ronn/test-reproducible-html.nix

diff --git a/pkgs/development/tools/ronn/default.nix b/pkgs/development/tools/ronn/default.nix
index 3569638b2183..4d06db77a692 100644
--- a/pkgs/development/tools/ronn/default.nix
+++ b/pkgs/development/tools/ronn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, bundlerEnv, bundlerUpdateScript, makeWrapper, groff }:
+{ stdenv, lib, bundlerEnv, bundlerUpdateScript, makeWrapper, groff, callPackage }:
 
 stdenv.mkDerivation rec {
   pname = "ronn";
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = bundlerUpdateScript "ronn";
 
+  passthru.tests.reproducible-html-manpage = callPackage ./test-reproducible-html.nix { };
+
   meta = with lib; {
     description = "markdown-based tool for building manpages";
     homepage = "https://rtomayko.github.io/ronn/";
diff --git a/pkgs/development/tools/ronn/gemset.nix b/pkgs/development/tools/ronn/gemset.nix
index 534741a69938..efe37564e36d 100644
--- a/pkgs/development/tools/ronn/gemset.nix
+++ b/pkgs/development/tools/ronn/gemset.nix
@@ -22,6 +22,11 @@
       type = "gem";
     };
     version = "2.2.0.1";
+    # Disable randomized mangling to make ronn's outputs reproducible
+    dontBuild = false;
+    postPatch = ''
+      substituteInPlace ext/generate.c --replace '#if DEBIAN_GLITCH' '#if 1'
+    '';
   };
   ronn = {
     source = {
diff --git a/pkgs/development/tools/ronn/test-reproducible-html.nix b/pkgs/development/tools/ronn/test-reproducible-html.nix
new file mode 100644
index 000000000000..6bc9d6cdbf9f
--- /dev/null
+++ b/pkgs/development/tools/ronn/test-reproducible-html.nix
@@ -0,0 +1,30 @@
+{ runCommand
+, diffutils
+, ronn
+}:
+runCommand "ronn-test-reproducible-html" { } ''
+  set -euo pipefail
+
+  cat > aprog.1.ronn << EOF
+  aprog
+  =====
+
+  ## AUTHORS
+
+  Vincent Haupert <veehaitch@users.noreply.github.com>
+  EOF
+
+  # We have to repeat the manpage generation a few times to be confident
+  # it is in fact reproducible.
+  for i in {1..20}; do
+    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-1
+    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-2
+
+    ${diffutils}/bin/diff -q aprog.1.html-1 aprog.1.html-2 \
+      || (printf 'The HTML manpage is not reproducible (round %d)' "$i" && exit 1)
+  done
+
+  echo 'The HTML manpage appears reproducible'
+
+  mkdir $out
+''
