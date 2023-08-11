From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "lib.types.string: Use lib.warn instead of deprecationMessage"
Date: Fri, 11 Aug 2023 00:55:49 +0000
Message-ID: <248444.patch.5441810d2a92@nixpkgs.nixlore.dev>
In-Reply-To: <248444@nixpkgs.nixlore.dev>
References: <248444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248444/commits/5441810d2a92481dd8348bde9dc6b2871935d763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5075a514030bd31f030eeac85ff7f0ebfdf1651a.

There's no option location in the lib.warn message, not even if you make
it fail using NIX_ABORT_ON_WARN

So let's revert the switch to lib.warn for now until a better solution
is figured out
---
 lib/types.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5ffbecda5db3..ddd37f260c9a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -436,12 +436,10 @@ rec {
 
     # Deprecated; should not be used because it quietly concatenates
     # strings, which is usually not what you want.
-    # We use a lib.warn because `deprecationMessage` doesn't trigger in nested types such as `attrsOf string`
-    string = lib.warn
-      "The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."
-      (separatedString "" // {
-        name = "string";
-      });
+    string = separatedString "" // {
+      name = "string";
+      deprecationMessage = "See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.";
+    };
 
     passwdEntry = entryType: addCheck entryType (str: !(hasInfix ":" str || hasInfix "\n" str)) // {
       name = "passwdEntry ${entryType.name}";
