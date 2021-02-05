From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] lib.sources.extend: init
Date: Fri, 05 Feb 2021 23:28:55 +0000
Message-ID: <112083.patch.802f84229a06@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/802f84229a065fb29589462aef46bf277905b1c7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 33cc8186fd58..dfd893d439a1 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -14,6 +14,7 @@ let
   inherit (lib)
     attrByPath
     boolToString
+    concatMapStrings
     filter
     getAttr
     isString
@@ -134,6 +135,13 @@ let
       }
     );
 
+  # extend : SourceLike -> [SourceLike] -> Source
+  # extend base extras : Source
+  #
+  # Produce a source that contains all the files in `base` and `extras` and
+  # points at the location of `base`.
+  extend = base: lib.foldl union base;
+
   # Identity of sources.union when it comes to the filter function
   empty = path: cleanSourceWith { src = path; filter = _: _: false; };
 
@@ -378,6 +386,7 @@ in {
     sourceFilesBySuffices
 
     empty
+    extend
     reparent
     setName
     trace
