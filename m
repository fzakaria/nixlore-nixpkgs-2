From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 17:03:24 +0000
Message-ID: <119883.patch.1ff5a1f1042a@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883/commits/1ff5a1f1042ac0737acd3bd5a6ea190c3ed0fd9a
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/nix/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 4ee45bf4bc8f..90d249feb5f2 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -12,6 +12,7 @@ rec {
     , packages ? []
     , texPackages ? {}
     , copySources ? false
+    , searchPath ? []
     }:
 
     assert generatePDF -> !generatePS;
@@ -32,7 +33,7 @@ rec {
         compressBlanksInIndex copySources;
 
       includes = map (x: [x.key (baseNameOf (toString x.key))])
-        (findLaTeXIncludes {inherit rootFile;});
+        (findLaTeXIncludes {inherit rootFile searchPath;});
 
       buildInputs = [ tex pkgs.perl ] ++ packages;
     };
@@ -43,11 +44,11 @@ rec {
   # \input{}), images (e.g. \includegraphics{}), bibliographies, and
   # so on.
   findLaTeXIncludes =
-    { rootFile
+    { rootFile, searchPath
     }:
 
     builtins.genericClosure {
-      startSet = [{key = rootFile;}];
+      startSet = [{key = toString rootFile;}];
 
       operator =
         {key, ...}:
@@ -63,9 +64,10 @@ rec {
             { rootFile = baseNameOf (toString rootFile); src = key; }
             "${pkgs.perl}/bin/perl ${./find-includes.pl}");
 
+          searchPath' = [(dirOf key)] ++ searchPath;
+
           # Look for the dependencies of `key', trying various
           # extensions determined by the type of each dependency.
-          # TODO: support a search path.
           foundDeps = dep: xs:
             let
               exts =
@@ -73,7 +75,9 @@ rec {
                 else if dep.type == "tex" then [".tex" ""]
                 else [""];
               fn = pkgs.lib.findFirst (fn: builtins.pathExists fn) null
-                (map (ext: dirOf key + ("/" + dep.name + ext)) exts);
+                (builtins.concatLists 
+                  (map (path: map (ext: toString "${path}/${dep.name}${ext}") exts) searchPath')
+                );
             in if fn != null then [{key = fn;}] ++ xs
                else xs;
 
