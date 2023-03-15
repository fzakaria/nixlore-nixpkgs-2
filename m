From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Implement unionPath and unionSubpath
Date: Wed, 15 Mar 2023 18:33:19 +0000
Message-ID: <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361/commits/f7d267b476bcff43de7b841411b41bf8192414eb
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index bd9268450c14..dd8e9b139415 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -290,6 +290,20 @@ let
       inherit (orig) name origSrc;
       filter = pathString: type: predicate { subpath = toSubpath pathString; inherit type; }
         && orig.filter pathString type;
+      };
+
+  unionPath = root: list:
+    lib.sources.predicateFilterPath {
+      src = root;
+      predicate = { path, ... }:
+        lib.any (el: lib.path.hasPrefix path el || lib.path.hasPrefix el path) list;
+    };
+
+  unionSubpath = root: list:
+    lib.sources.predicateFilterSubpath {
+      src = root;
+      predicate = { subpath, ... }:
+        lib.any (el: lib.path.subpath.hasPrefix subpath el || lib.path.subpath.hasPrefix el subpath) list;
     };
 
 in {
@@ -313,5 +327,7 @@ in {
     trace
     predicateFilterPath
     predicateFilterSubpath
+    unionPath
+    unionSubpath
     ;
 }
