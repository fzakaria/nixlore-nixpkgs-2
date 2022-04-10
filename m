From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/strings: remove let from hasInfix
Date: Sun, 10 Apr 2022 19:39:04 +0000
Message-ID: <168175.patch.38e0a5f551a4@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175/commits/38e0a5f551a49410cccae86996ef66968ad94861
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 lib/strings.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 6684949914a5..2dee58d6a37f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -252,9 +252,8 @@ rec {
       hasInfix "foo" "abcd"
       => false
   */
-  hasInfix = infix:
-    let matchInfix = builtins.match ".*${escapeRegex infix}.*";
-    in content: matchInfix content != null;
+  hasInfix = infix: content:
+    builtins.match ".*${escapeRegex infix}.*" content != null;
 
   /* Convert a string to a list of characters (i.e. singleton strings).
      This allows you to, e.g., map a function over each character.  However,
