From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib/generators.toPretty: add `searchPath`
Date: Thu, 01 Dec 2022 20:43:18 +0000
Message-ID: <203994.patch.a79632ac8ca9@nixpkgs.nixlore.dev>
In-Reply-To: <203994@nixpkgs.nixlore.dev>
References: <203994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203994/commits/a79632ac8ca9f882215f9eccf8d7ac9042ed7400
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides a mechanism for rendering paths relative to a known prefix
using angle bracket syntax. Backed by `lib.strings.lookupPrefix`.
---
 lib/generators.nix | 12 ++++++++++--
 lib/tests/misc.nix |  7 ++++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index f36d9a1da124..b75aafabe464 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -289,7 +289,12 @@ rec {
        (This means fn is type Val -> String.) */
     allowPrettyValues ? false,
     /* If this option is true, the output is indented with newlines for attribute sets and lists */
-    multiline ? true
+    multiline ? true,
+    /* Render paths with these prefixes using angle bracket syntax, e.g.
+         toPretty { searchPath = [ { name = "foo"; root = "/path/to/foo"; } ]; } /path/to/foo/bar/qux
+         ==> "<foo/bar/qux>"
+       Type: [ { name = string; root = string or path; } ] */
+    searchPath ? []
   }:
     let
     go = indent: v: with builtins;
@@ -316,7 +321,10 @@ rec {
     else if true  ==   v then "true"
     else if false ==   v then "false"
     else if null  ==   v then "null"
-    else if isPath     v then toString v
+    else if isPath     v then
+      let res = libStr.lookupPrefix searchPath v; in
+      if res ? source then "<${res.source}${libStr.optionalString (res.path != "") "/"}${res.path}>"
+                      else res.path
     else if isList     v then
       if v == [] then "[ ]"
       else "[" + introSpace
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4c18ad10d5ec..3ee911c22730 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -731,8 +731,9 @@ runTests {
   testToPretty =
     let
       deriv = derivation { name = "test"; builder = "/bin/sh"; system = "aarch64-linux"; };
+      searchPath = [ { name = "foo"; root = /path/to/foo; } ];
     in {
-    expr = mapAttrs (const (generators.toPretty { multiline = false; })) rec {
+    expr = mapAttrs (const (generators.toPretty { multiline = false; inherit searchPath; })) rec {
       int = 42;
       float = 0.1337;
       bool = true;
@@ -740,6 +741,8 @@ runTests {
       string = "fn\${o}\"r\\d";
       newlinestring = "\n";
       path = /. + "/foo";
+      relativePath = /path/to/foo/bar/qux;
+      rootPath = /path/to/foo;
       null_ = null;
       function = x: x;
       functionArgs = { arg ? 4, foo }: arg;
@@ -757,6 +760,8 @@ runTests {
       string = ''"fn\''${o}\"r\\d"'';
       newlinestring = "\"\\n\"";
       path = "/foo";
+      relativePath = "<foo/bar/qux>";
+      rootPath = "<foo>";
       null_ = "null";
       function = "<function>";
       functionArgs = "<function, args: {arg?, foo}>";
