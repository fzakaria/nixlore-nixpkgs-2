From: "Erlend Pedersen" <erlendpe@online.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-manual: lib.attrsets.mapAttrsToList returns a list
Date: Sat, 08 May 2021 10:31:35 +0000
Message-ID: <122179.patch.73ce82b435a0@nixpkgs.nixlore.dev>
In-Reply-To: <122179@nixpkgs.nixlore.dev>
References: <122179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122179/commits/73ce82b435a08305146cacf649da757a37ff0fc5
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 2 +-
 lib/attrsets.nix                   | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index de8414249abf..912d6d477984 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -855,7 +855,7 @@ lib.attrsets.mapAttrs' (name: value: lib.attrsets.nameValuePair ("foo_" + name)
   <title><function>lib.attrsets.mapAttrsToList</function></title>
 
   <subtitle><literal>mapAttrsToList :: (String -> Any -> Any) ->
-   AttrSet -> Any</literal>
+   AttrSet -> [Any]</literal>
   </subtitle>
 
   <xi:include href="./locations.xml" xpointer="lib.attrsets.mapAttrsToList" />
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 0ce3aaeca452..5c787940cb0c 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -243,6 +243,10 @@ rec {
   /* Call a function for each attribute in the given set and return
      the result in a list.
 
+     Type:
+       mapAttrsToList ::
+         (String -> a -> b) -> AttrSet -> [b]
+
      Example:
        mapAttrsToList (name: value: name + value)
           { x = "a"; y = "b"; }
