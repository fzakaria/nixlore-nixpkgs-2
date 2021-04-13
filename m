From: "Dusk Banks" <me@bb010g.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/lists: introduce fastUnique
Date: Tue, 13 Apr 2021 04:45:29 +0000
Message-ID: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
In-Reply-To: <119286@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286/commits/5d25df5278ef15d0cca485af944c6af11e788359
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more efficient alternative to unique if sorted output is acceptable.
---
 lib/default.nix |  4 ++--
 lib/lists.nix   | 11 +++++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 3bff968a60e4..49bb873fc8ef 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -83,8 +83,8 @@ let
       ifilter0 concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
       reverseList listDfs toposort sort naturalSort compareLists take
-      drop sublist last init crossLists uniq uniqBy unique intersectLists
-      subtractLists mutuallyExclusive groupBy groupBy';
+      drop sublist last init crossLists uniq uniqBy unique fastUnique
+      intersectLists subtractLists mutuallyExclusive groupBy groupBy';
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
       intersperse concatStringsSep concatMapStringsSep
       concatImapStringsSep makeSearchPath makeSearchPathOutput
diff --git a/lib/lists.nix b/lib/lists.nix
index 98007d2a972d..54998d4048e0 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -728,6 +728,17 @@ rec {
   */
   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
 
+  /* Sort and remove duplicate elements from the list.
+     O(n) complexity on top of `sort`.
+
+     Type: fastUnique :: (a -> a -> bool) -> [a] -> [a]
+
+     Example:
+       fastUnique (a: b: a < b) [ 3 2 3 4 ]
+       => [ 2 3 4 ]
+  */
+  fastUnique = comparator: list: uniq (sort comparator list);
+
   /* Intersects list 'e' and another list. O(nm) complexity.
 
      Example:
