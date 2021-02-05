From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] lib.sources.extend: Use name from first argument
Date: Fri, 05 Feb 2021 23:29:06 +0000
Message-ID: <112083.patch.5ccf760dcba2@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/5ccf760dcba27e8f3f6e37eb3004d2ea8521521c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index b4c1414c5b7a..8a6e4349f61f 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -121,6 +121,9 @@ let
     When used in the `stdenv` `src` parameter, the whole source will be copied
     and the build script will `cd` into the path that corresponds to `base`.
 
+    The result will match the first argument with respect to the name and
+    original location of the subpath (see `sources.pointAt`).
+
     Type:
       extend : SourceLike -> [SourceLike] -> Source
   */
@@ -149,7 +152,7 @@ let
       fromSourceAttributes {
         origSrc = root;
         filter = path: type: sourcesIncludingPath path != [];
-        name = "source";
+        name = baseAttrs.name;
         subpath = absolutePathComponentsBetween root baseAttrs.origSrc ++ baseAttrs.subpath;
       };
 
