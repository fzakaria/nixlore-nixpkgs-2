From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Fri, 24 Feb 2023 23:02:34 +0000
Message-ID: <218106.patch.6df339be4cc6@nixpkgs.nixlore.dev>
In-Reply-To: <218106@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106/commits/6df339be4cc6f9d0fa008919879ed76d861c9adc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`takeWhile` returns a list of all elements until a predicate matches an element.

`dropWhile` returns a list of all elements after a predicate matches an element.
---
 lib/default.nix    |  2 +-
 lib/lists.nix      | 39 +++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 14 ++++++++++++++
 3 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index dc4df9575418..92cc13dc206b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -90,7 +90,7 @@ let
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range replicate partition zipListsWith zipLists
       reverseList listDfs toposort sort naturalSort compareLists take
-      drop sublist last init crossLists unique intersectLists
+      drop takeWhile dropWhile sublist last init crossLists unique intersectLists
       subtractLists mutuallyExclusive groupBy groupBy';
     inherit (self.strings) concatStrings concatMapStrings concatImapStrings
       intersperse concatStringsSep concatMapStringsSep
diff --git a/lib/lists.nix b/lib/lists.nix
index 2186cd4a79f6..66ef65549242 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -582,6 +582,45 @@ rec {
     # Input list
     list: sublist count (length list) list;
 
+  /* Return a list of all elements until a predicate matches an element.
+
+     Type: takeWhile :: (a -> Bool) -> [a] -> [a]
+
+     Example:
+       takeWhile (x: x < 3) [ 1 2 3 4 5 ]
+       => [ 1 2 ]
+       takeWhile (x: elem x ["a" "b"]) [ "a" "a" "b" "c" "a" ]
+       => [ "a" "a" "b" ]
+  */
+  takeWhile = pred: list: let
+    listWithIndices = imap0 (index: value: { inherit index value; }) list;
+    firstPredFailure = findFirst
+                         ({ index, value }: !(pred value))
+                         { index = length list; }
+                         listWithIndices;
+  in take firstPredFailure.index list;
+    # if list == [] || !(pred (head list))
+    #   then []
+    #   else [ (head list) ] ++ (takeWhile pred (tail list));
+
+  /* Return a list of all elements after a predicate matches an element.
+
+     Type: dropWhile :: (a -> Bool) -> [a] -> [a]
+
+     Example:
+       dropWhile (x: x < 3) [ 1 2 3 4 5 ]
+       => [ 3 4 5 ]
+       dropWhile (x: elem x ["a" "b"]) [ "a" "a" "b" "c" "a" ]
+       => [ "c" "a" ]
+  */
+  dropWhile = pred: list: let
+    listWithIndices = imap0 (index: value: { inherit index value; }) list;
+    firstPredFailure = findFirst
+                         ({ index, value }: !(pred value))
+                         { index = length list; }
+                         listWithIndices;
+  in drop firstPredFailure.index list;
+
   /* Return a list consisting of at most `count` elements of `list`,
      starting at index `start`.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 406656dac1a9..5d8089c1adf8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -466,6 +466,20 @@ runTests {
     ([ 1 2 3 ] == (take 4 [  1 2 3 ]))
   ];
 
+  testTakeWhile = testAllTrue [
+    ([ 1 2 ] == (takeWhile (x: x < 3) [ 1 2 3 4 5 ]))
+    ([ "a" "a" "b" ] == (takeWhile (x: elem x ["a" "b"]) [ "a" "a" "b" "c" "a" ]))
+    ([ 1 1 1 ] == (takeWhile (x: x < 3) [ 1 1 1 ]))
+    ([ ] == (takeWhile (x: x < 0) [ 1 1 1 ]))
+  ];
+
+  testDropWhile = testAllTrue [
+    ([ 3 4 5 ] == (dropWhile (x: x < 3) [ 1 2 3 4 5 ]))
+    ([ "c" "a" ] == (dropWhile (x: elem x ["a" "b"]) [ "a" "a" "b" "c" "a" ]))
+    ([ ] == (dropWhile (x: x < 3) [ 1 1 1 ]))
+    ([ 1 1 1 ] == (dropWhile (x: x < 0) [ 1 1 1 ]))
+  ];
+
   testFoldAttrs = {
     expr = foldAttrs (n: a: [n] ++ a) [] [
     { a = 2; b = 7; }
