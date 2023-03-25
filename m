From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] Slight branch optimization
Date: Sat, 25 Mar 2023 01:13:49 +0000
Message-ID: <222981.patch.f9e0c13c5506@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/f9e0c13c55069e3476df940fba82f567f97bd418
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids a more costly string comparison, favoring an isString instead
---
 lib/fileset.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 40391960593f..c156ab8cae91 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -198,13 +198,13 @@ let
   # null    | 2 null  | 2 attrs | 2 dir | 2 str |
   # attrs   | 3 attrs | 1 rec   | 2 dir |   -   |
   # dir     | 3 dir   | 3 dir   | 2 dir |   -   |
-  # str     | 3 str   |   -     |   -   | 3 str |
+  # str     | 3 str   |   -     |   -   | 2 str |
   _unionTree = lhs: rhs:
     # Branch 1
     if isAttrs lhs && isAttrs rhs then
       mapAttrs (name: _unionTree lhs.${name}) rhs
     # Branch 2
-    else if lhs == null || rhs == "directory" then
+    else if lhs == null || isString rhs then
       rhs
     # Branch 3
     else
@@ -218,13 +218,13 @@ let
   # null    | 2 null  | 2 null  | 2 null  | 2 null |
   # attrs   | 3 null  | 1 rec   | 2 attrs |   -    |
   # dir     | 3 null  | 3 attrs | 2 dir   |   -    |
-  # str     | 3 null  |   -     |   -     | 3 str  |
+  # str     | 3 null  |   -     |   -     | 2 str  |
   _intersectTree = lhs: rhs:
     # Branch 1
     if isAttrs lhs && isAttrs rhs then
       mapAttrs (name: _intersectTree lhs.${name}) rhs
     # Branch 2
-    else if lhs == null || rhs == "directory" then
+    else if lhs == null || isString rhs then
       lhs
     # Branch 3
     else
