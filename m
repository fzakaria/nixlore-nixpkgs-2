From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] lib.path.difference: Only trigger non-empty assert for commonAncestor
Date: Fri, 06 Jan 2023 20:50:06 +0000
Message-ID: <209375.patch.5e5b9d8123e1@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375/commits/5e5b9d8123e1a2ec5b52418ad3f08dbd5d037713
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index bc439ccaddbd..45f4f72f4e40 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -182,7 +182,11 @@ in /* No rec! Add dependencies on this file at the top. */ {
         deconstructPath value // { inherit name value; }
       ) paths;
 
-      first = head deconstructed;
+      first =
+        assert assertMsg
+          (paths != {})
+          "lib.path.difference: An empty attribute set was given, but was expecting a non-empty attribute set";
+        head deconstructed;
 
       # The common root to all paths, errors if there are different roots
       commonRoot =
@@ -227,9 +231,6 @@ in /* No rec! Add dependencies on this file at the top. */ {
     assert assertMsg
       (isAttrs paths)
       "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";
-    assert assertMsg
-      (paths != {})
-      "lib.path.difference: An empty attribute set was given, but was expecting a non-empty attribute set";
     {
       inherit commonAncestor subpaths;
     };
