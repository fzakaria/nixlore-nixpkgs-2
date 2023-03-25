From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] lib.fileset.getInfluenceBase: init
Date: Sat, 25 Mar 2023 01:14:02 +0000
Message-ID: <222981.patch.633e7852e1d9@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/633e7852e1d9761a9061dd30e5bb39c4fdf6c5c8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 9567868ad62d..4b376aa45659 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -115,7 +115,7 @@ let
   # Type: Path -> <tree> -> <fileset>
   _create = base: tree: {
     _type = "fileset";
-    # All properties are internal
+    # All attributes are internal
     _base = base;
     _tree = tree;
     # Double __ to make it be evaluated and ordered first
@@ -635,6 +635,31 @@ in {
     else
       _create path null;
 
+  /*
+  Return the common ancestor directory of all file set operations used to construct this file set, meaning that nothing outside the this directory can influence the set of files included.
+
+  Type:
+    getInfluenceBase :: FileSet -> Path
+
+  Example:
+    getInfluenceBase ./Makefile
+    => ./.
+
+    getInfluenceBase ./src
+    => ./src
+
+    getInfluenceBase (fileFilter (file: false) ./.)
+    => ./.
+
+    getInfluenceBase (union ./Makefile ../default.nix)
+    => ../.
+  */
+  getInfluenceBase = maybeFileset:
+    let
+      fileset = _coerce "getInfluenceBase" "argument" maybeFileset;
+    in
+    fileset._base;
+
   /*
   Incrementally evaluate and trace a file set in a pretty way.
   Functionally this is the same as splitting the result from `lib.fileset.pretty` into lines and tracing those.
