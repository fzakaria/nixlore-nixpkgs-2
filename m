From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] lib.lists.commonPrefix[Length]: init
Date: Sat, 25 Mar 2023 01:13:44 +0000
Message-ID: <222981.patch.e05665645f84@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/e05665645f841801332ffc2c04b98a0ea976f0f3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/lists.nix b/lib/lists.nix
index 5d9af0cf7114..bea9bf43c243 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -612,6 +612,19 @@ rec {
     # Input list
     list: sublist count (length list) list;
 
+  commonPrefixLength = lhs: rhs:
+    let
+      minLength = min (length lhs) (length rhs);
+      recurse = index:
+        if index >= minLength || elemAt lhs index != elemAt rhs index then
+          index
+        else
+          recurse (index + 1);
+    in recurse 0;
+
+  commonPrefix = lhs: rhs:
+    take (commonPrefixLength lhs rhs) lhs;
+
   /* Return a list consisting of at most `count` elements of `list`,
      starting at index `start`.
 
