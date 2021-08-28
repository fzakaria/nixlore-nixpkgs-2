From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: stringlike values considered strings
Date: Sat, 28 Aug 2021 21:08:45 +0000
Message-ID: <136063.patch.3f850dfb9061@nixpkgs.nixlore.dev>
In-Reply-To: <136063@nixpkgs.nixlore.dev>
References: <136063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136063/commits/3f850dfb90610a607ccda7fbeaff12d5ee87836a
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike values that must be explicitly converted to strings, "stringlike"
can be used anywhere as strings.
---
 lib/strings.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index e875520c6858..ba88504e7e3f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -23,7 +23,6 @@ rec {
     isList
     isAttrs
     isPath
-    isString
     match
     parseDrvName
     readFile
@@ -912,11 +911,14 @@ rec {
      string interpolations and in most functions that expect a string.
    */
   isStringLike = x:
-    isString x ||
+    builtins.isString x ||
     isPath x ||
     x ? outPath ||
     x ? __toString;
 
+  /* Check whether something can be used as a string */
+  isString = isStringLike;
+
   /* Check whether a value is a store path.
 
      Example:
