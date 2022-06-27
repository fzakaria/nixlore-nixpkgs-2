From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.types: add floats.between
Date: Mon, 27 Jun 2022 21:43:29 +0000
Message-ID: <179387.patch.327ee1a87a7f@nixpkgs.nixlore.dev>
In-Reply-To: <179387@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387/commits/327ee1a87a7f19528682069e1aeb5806a4700c36
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 354714b28733..75147e6fcd0d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -297,6 +297,27 @@ rec {
         merge = mergeEqualOption;
     };
 
+    # Specialized subdomains of float
+    floats = {
+      /* A float with a fixed range.
+       *
+       * Example:
+       *   (floats.between 0.0 100.0).check (-0.1)
+       *   => false
+       *   (floats.between 0.0 100.0).check (101.0)
+       *   => false
+       *   (floats.between 0.0 1.0).check 0.5
+       *   => true
+       */
+      between = lowest: highest:
+        assert lib.assertMsg (lowest <= highest)
+          "floats.between: lowest must be smaller than highest";
+        addCheck float (x: x >= lowest && x <= highest) // {
+          name = "floatBetween";
+          description = "float between ${toString lowest} and ${toString highest}";
+        };
+    };
+
     str = mkOptionType {
       name = "str";
       description = "string";
