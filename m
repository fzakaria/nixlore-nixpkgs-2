From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] lib.fileset.traceVal: init
Date: Sat, 25 Mar 2023 01:14:03 +0000
Message-ID: <222981.patch.63957e2c8fc2@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/63957e2c8fc22f9125c3b265e58df2c8516c4366
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 4b376aa45659..26a9deda4a0e 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -700,6 +700,21 @@ in {
       fileset._base
       simpleTree;
 
+  /*
+  The same as `lib.fileset.trace`, but instead of taking an argument for the value to return, the given file set is returned instead.
+
+  Type:
+    traceVal :: { expand :: Bool ? false } -> FileSet -> FileSet
+  */
+  traceVal = { expand ? false }: maybeFileset:
+    let
+      fileset = _coerce "traceVal" "second argument" maybeFileset;
+      simpleTree = _simplifyTree expand fileset._base fileset._tree;
+    in
+    _prettyFoldl' (acc: el: builtins.trace el acc) fileset
+      fileset._base
+      simpleTree;
+
   /*
   The same as `lib.fileset.trace`, but instead of tracing each line, the result is returned as a string.
 
