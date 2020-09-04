From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/types: Set deprecationMessage for types.string
Date: Fri, 04 Sep 2020 12:11:55 +0000
Message-ID: <97114.patch.2bed3b2ad7e6@nixpkgs.nixlore.dev>
In-Reply-To: <97114@nixpkgs.nixlore.dev>
References: <97114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97114/commits/2bed3b2ad7e671f75580c0df7d2b644bde0181b7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index caeb688fd908..005be5123e7e 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -225,8 +225,10 @@ rec {
 
     # Deprecated; should not be used because it quietly concatenates
     # strings, which is usually not what you want.
-    string = warn "types.string is deprecated because it quietly concatenates strings"
-      (separatedString "");
+    string = separatedString "" // {
+      name = "string";
+      deprecationMessage = "See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.";
+    };
 
     attrs = mkOptionType {
       name = "attrs";
