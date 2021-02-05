From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] lib.sources: Support paths with metadata
Date: Fri, 05 Feb 2021 23:29:05 +0000
Message-ID: <112083.patch.35c240ea1806@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/35c240ea1806c44b6a2662e6abb89e6aa909fb9f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      |  4 ++++
 lib/tests/sources.sh | 10 ++++++++++
 2 files changed, 14 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index b7303ac5682b..b4c1414c5b7a 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -446,6 +446,10 @@ let
           path string: ${src}''
       else
         toSourceAttributes (/. + src)
+    else if src ? outPath && typeOf src.outPath == "path" then
+      # Sometimes, path-like attrsets are constructed to augment a path with
+      # a bit of metadata.
+      toSourceAttributes src.outPath
     else
       throw "A value of type ${typeOf src} can not be automatically converted to a source.";
 
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 478f719bf02a..fdd27e1073e9 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -58,6 +58,16 @@ dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
 EOF
 ) || die "sources.filter"
 
+dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
+  sources.filter (path: type: ! hasSuffix ".bar" path) { outPath = ./.; fetcherLikeMetadata = "included"; }
+}")')"
+(cd $dir; find) | sort -f | diff -U10 - <(cat <<EOF
+.
+./module.o
+./README.md
+EOF
+) || die "paths with metadata are also sources"
+
 dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
   cleanSourceWith { src = cleanSource '"$work"'; filter = path: type: ! hasSuffix ".bar" path; }
 }")')"
