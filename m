From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] lib.strings: Add isSimpleCoercibleToString
Date: Wed, 28 Dec 2022 23:05:17 +0000
Message-ID: <208168.patch.67cfc7a8f687@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168/commits/67cfc7a8f68776cbd7cf73e3c79b4cdd3ea102c4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 20f6db08cebc..039a9ed1db1c 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -805,6 +805,17 @@ rec {
     x ? outPath ||
     x ? __toString;
 
+  /* Check whether a value can be coerced to a string,
+     The value must be a string, path, or attribute set.
+
+     This follows Nix's internal coerceToString(coerceMore = false) logic,
+     except for external types, for which we return false.
+   */
+  isSimpleCoercibleToString = x:
+    elem (typeOf x) [ "path" "string" ] ||
+    x ? outPath ||
+    x ? __toString;
+
   /* Check whether a value is a store path.
 
      Example:
