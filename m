From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update lib/attrsets.nix
Date: Sun, 22 Jan 2023 23:26:17 +0000
Message-ID: <212189.patch.a4e3e1625821@nixpkgs.nixlore.dev>
In-Reply-To: <212189@nixpkgs.nixlore.dev>
References: <212189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212189/commits/a4e3e16258210b3300aaf247033f941d36b58c28
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/attrsets.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 23d4a762f2fb..1a51225a80ed 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -483,7 +483,10 @@ rec {
      the *leaf* attributes of a potentially-nested attribute set:
      the second argument of the function will never be an attrset.
      Also, the first argument of the argument function is a *list*
-     of the names of the containing attributes.
+     of the attribute names that form the path to the leaf attribute.
+
+     For a function that gives you control over what counts as a leaf,
+     see `mapAttrsRecursiveCond`.
 
      Example:
        mapAttrsRecursive (path: value: concatStringsSep "-" (path ++ [value]))
