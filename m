From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lib.isStringLike: Remove use of list
Date: Wed, 28 Dec 2022 23:05:29 +0000
Message-ID: <208168.patch.d103811173b7@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168/commits/d103811173b7b608b2639af61d422736bf715a8e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current implementation of Nix, this list would be allocated
over and over. Iirc pennae tried to optimize static list allocation,
but gained no significant performance improvement.
---
 lib/strings.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index db89f60c480c..2188fcb1dbfd 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -18,6 +18,7 @@ rec {
     isInt
     isList
     isAttrs
+    isPath
     isString
     match
     parseDrvName
@@ -821,7 +822,8 @@ rec {
      string interpolations and in most functions that expect a string.
    */
   isStringLike = x:
-    elem (typeOf x) [ "path" "string" ] ||
+    isString x ||
+    isPath x ||
     x ? outPath ||
     x ? __toString;
 
