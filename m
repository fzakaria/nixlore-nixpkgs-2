From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.mapAttrs': fix example
Date: Sun, 15 Jan 2023 22:49:34 +0000
Message-ID: <210995.patch.ebfd459e6eaf@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995/commits/ebfd459e6eafae35f6e980ae0355e05770793844
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1a7b90593b1d..bd2f0d0c257f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -440,11 +440,11 @@ rec {
 
 
   /* Like `mapAttrs`, but allows the name of each attribute to be
-     changed in addition to the value.  The applied function should
-     return both the new name and value as a `nameValuePair`.
+     changed in addition to the value. The applied function should
+     return both the new name and new value.
 
      Example:
-       mapAttrs' (name: value: nameValuePair ("foo_" + name) ("bar-" + value))
+       mapAttrs' (name: value: { name = "foo_" + name; value = "bar-" + value; })
           { x = "a"; y = "b"; }
        => { foo_x = "bar-a"; foo_y = "bar-b"; }
 
