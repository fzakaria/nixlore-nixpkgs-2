From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: introduce `forEachAttr` = flip mapAttrs
Date: Wed, 15 Sep 2021 14:27:12 +0000
Message-ID: <138012.patch.7fe067753fd9@nixpkgs.nixlore.dev>
In-Reply-To: <138012@nixpkgs.nixlore.dev>
References: <138012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138012/commits/7fe067753fd98ae86c0e341542745c5a7ffaaa1c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 31fddc59e20e..0ee0839b2dbe 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -161,6 +161,16 @@ rec {
         ) a (attrNames n)
     ) {} list_of_attrs;
 
+  /*  Apply the function to each element in the attribute set. Same as
+      `mapAttrs`, but arguments flipped.
+
+     Example:
+       forEachAttr { x = "foo"; y = "bar"; } (name: value:
+         name + "-" + value
+       )
+       => { x = "x-foo"; y = "y-bar"; }
+  */
+  forEachAttr = set: f: mapAttrs f set;
 
   /* Recursively collect sets that verify a given predicate named `pred'
      from the set `attrs'.  The recursion is stopped when the predicate is
