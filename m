From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/attrsets: Make genAttrs deprecation "TODO"
Date: Fri, 06 Jan 2023 20:51:01 +0000
Message-ID: <209376.patch.6f0562b6c382@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376/commits/6f0562b6c3820e21cfdf25889477fe47d5acdcd8
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As roberth pointed out, deprecating mid release-cycle would cause
unintended breakage for both many packages and with the 22.11
installer, making use of 22.11 install ISOs to install unstable
difficult.

I left the warning code commented-out for ease of later use.
---
 lib/attrsets.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 2d0ca5018556..4bd833f4977f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -551,9 +551,20 @@ rec {
     list:
     listToAttrs (map (n: nameValuePair n (f n)) list);
 
-  # DEPRECATED
-  genAttrs = lib.warn
-    "lib.genAttrs is deprecated, use lib.mapListToAttrs instead" (flip mapListToAttrs);
+  /* Generate an attribute set by mapping a function over a list of
+     attribute names.
+
+     Example:
+       genAttrs [ "foo" "bar" ] (name: "x_" + name)
+       => { bar = "x_bar"; foo = "x_foo"; }
+
+     Type:
+       genAttrs :: [String] -> (String -> Any) -> AttrSet
+  */
+  # TODO: DEPRECATE ON RELEASE
+  genAttrs =
+  #  lib.warn "lib.genAttrs is deprecated, use lib.mapListToAttrs instead"
+  (flip mapListToAttrs);
 
   /* Generate an attribute set by mapping a `NameValuePair` over a list of values.
 
