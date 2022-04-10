From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/strings: optimise hasInfix function
Date: Sun, 10 Apr 2022 19:39:01 +0000
Message-ID: <168175.patch.9db95e0763a5@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175/commits/9db95e0763a5c7efcdbc934e18c737b48cd88014
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d34263c99494..deb1af3f3c17 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -254,9 +254,13 @@ rec {
   */
   hasInfix = infix: content:
     let
-      drop = x: substring 1 (stringLength x) x;
-    in hasPrefix infix content
-      || content != "" && hasInfix infix (drop content);
+      infixLength = stringLength infix;
+      contentLength = stringLength content;
+      stopAt = contentLength - infixLength;
+      hasInfix' = offset:
+        substring offset infixLength content == infix
+        || offset < stopAt && hasInfix' (offset + 1);
+    in hasInfix' 0;
 
   /* Convert a string to a list of characters (i.e. singleton strings).
      This allows you to, e.g., map a function over each character.  However,
