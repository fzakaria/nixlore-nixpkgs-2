From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add `removeAll` as alias to `subtractLists`
Date: Mon, 25 Oct 2021 18:39:11 +0000
Message-ID: <142881.patch.fa940161dee7@nixpkgs.nixlore.dev>
In-Reply-To: <142881@nixpkgs.nixlore.dev>
References: <142881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142881/commits/fa940161dee75644d049818ce930d03be825f21a
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I constantly find myself looking for a `remove` function that can take a
list of elements to remove, only to not find it and then remember that
`subtractLists` is what I'm looking for.

I figured we could introduce a `removeAll` as an alias to
`subtractLists`, this way users simply grepping for `remove` would hit
the correct function, and also usage when filtering `buildInputs` could
read more naturally.

Alternatively, we could just direct users to `subtractLists` in the
documentation for `remove`.

Not sure what our policy on aliased functions are, hopefuly this is
alright.
---
 lib/lists.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/lists.nix b/lib/lists.nix
index e469f3ef2652..ced30da979ba 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -151,6 +151,17 @@ rec {
     # Element to remove from the list
     e: filter (x: x != e);
 
+
+  /* Remove all elements in 'es' from a list. Useful for buildInputs.
+
+     Type: removeAll :: [a] -> [a] -> [a]
+
+     Example:
+       removeAll [ 1 2 ] [ 1 2 3 2 1 ]
+       => [ 3 ]
+  */
+  removeAll = subtractLists;
+
   /* Find the sole element in the list matching the specified
      predicate, returns `default` if no such element exists, or
      `multiple` if there are multiple matching elements.
