From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/strings: optimise hasInfix further using regex
Date: Sun, 10 Apr 2022 19:39:02 +0000
Message-ID: <168175.patch.f148872839e1@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175/commits/f148872839e1113f9df5b62fb2a33f131f7c5538
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index deb1af3f3c17..6684949914a5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -252,15 +252,9 @@ rec {
       hasInfix "foo" "abcd"
       => false
   */
-  hasInfix = infix: content:
-    let
-      infixLength = stringLength infix;
-      contentLength = stringLength content;
-      stopAt = contentLength - infixLength;
-      hasInfix' = offset:
-        substring offset infixLength content == infix
-        || offset < stopAt && hasInfix' (offset + 1);
-    in hasInfix' 0;
+  hasInfix = infix:
+    let matchInfix = builtins.match ".*${escapeRegex infix}.*";
+    in content: matchInfix content != null;
 
   /* Convert a string to a list of characters (i.e. singleton strings).
      This allows you to, e.g., map a function over each character.  However,
