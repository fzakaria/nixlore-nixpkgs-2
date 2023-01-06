From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/attrsets: Fix mapListToAttrs arg flip
Date: Fri, 06 Jan 2023 20:51:02 +0000
Message-ID: <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376/commits/195c0a418fbc0ae6b8804d95aca2d0a3e2ad0619
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As roberth pointed out, the documentation of the `mapListToAttrs`
function, renamed from `genAttrs` and having its arguments flipped, did
not have the changes in argument ordering reflected in the
documentation.

Updating the documentation example and type to reflect the modification.
---
 lib/attrsets.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4bd833f4977f..f3dcf1f1878d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -538,11 +538,11 @@ rec {
      attribute names.
 
      Example:
-       mapListToAttrs [ "foo" "bar" ] (name: "x_" + name)
+       mapListToAttrs (name: "x_" + name) [ "foo" "bar" ]
        => { bar = "x_bar"; foo = "x_foo"; }
 
      Type:
-       mapListToAttrs :: [String] -> (String -> Any) -> AttrSet
+       mapListToAttrs :: (String -> Any) -> [String] -> AttrSet
   */
   mapListToAttrs =
     # A function, given a string, that produces a corresponding value
