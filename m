From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems/inspect.nix: factor out toPretty
Date: Tue, 28 Mar 2023 23:28:00 +0000
Message-ID: <223660.patch.5f0bbb412310@nixpkgs.nixlore.dev>
In-Reply-To: <223660@nixpkgs.nixlore.dev>
References: <223660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223660/commits/5f0bbb4123101652b5eadb95c8fac75b49f705d9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit factors out the pattern-list pretty printer added to
`check-meta.nix` in #222852 so it can be used elsewhere.

It also disables (by default) multiline output and filters
informationless entries like parsed={} before printing.
---
 lib/systems/inspect.nix            | 18 ++++++++++++++++++
 pkgs/stdenv/generic/check-meta.nix |  5 +----
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index b32c8630107b..619f8d814e31 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -105,4 +105,22 @@ rec {
   platformPatterns = mapAttrs (_: p: { parsed = {}; } // p) {
     isStatic = { isStatic = true; };
   };
+
+  # Converts a pattern, string, or list thereof into readable form
+  # for debugging.  The first argument can be used to override the
+  # options passed to `lib.generators.toPretty`.
+  toPretty =
+    options:
+    platforms:
+    let
+      options' = {
+        allowPrettyValues = true;
+        multiline = false;
+      } // options;
+      # remove extraneous `parsed={}` entries which convey no information
+      simplify = pat:
+        if lib.isAttrs pat
+        then lib.filterAttrs (k: v: !(k == "parsed" && v == {})) pat
+        else pat;
+    in lib.generators.toPretty options' (map simplify (lib.toList platforms));
 }
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7f317c787b04..45d8d492be5d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -368,10 +368,7 @@ let
     else if !allowBroken && attrs.meta.broken or false then
       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
-      let toPretty = lib.generators.toPretty {
-            allowPrettyValues = true;
-            indent = "  ";
-          };
+      let toPretty = lib.systems.inspect.toPretty { };
       in { valid = "no"; reason = "unsupported";
            errormsg = ''
              is not available on the requested hostPlatform:
