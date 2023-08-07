From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.path: Add argument docs when missing
Date: Mon, 07 Aug 2023 22:12:29 +0000
Message-ID: <247825.patch.e3ff8dbedaa0@nixpkgs.nixlore.dev>
In-Reply-To: <247825@nixpkgs.nixlore.dev>
References: <247825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247825/commits/e3ff8dbedaa0a0ee62b98b076531dbc62da50785
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 5b2f28e90dff..1a55a2a7be8d 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -307,7 +307,9 @@ in /* No rec! Add dependencies on this file at the top. */ {
       splitRoot "/foo/bar"
       => <error>
   */
-  splitRoot = path:
+  splitRoot =
+    # The path to split the root off of
+    path:
     assert assertMsg
       (isPath path)
       "lib.path.splitRoot: Argument is of type ${typeOf path}, but a path was expected";
@@ -466,6 +468,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
       => <error>
   */
   subpath.components =
+    # The subpath string to split into components
     subpath:
     assert assertMsg (isValid subpath) ''
       lib.path.subpath.components: Argument is not a valid subpath string:
