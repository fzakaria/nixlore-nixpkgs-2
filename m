From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] types/lengthCheckedString: init
Date: Thu, 17 Nov 2022 12:37:55 +0000
Message-ID: <201625.patch.37f3bec3d6a5@nixpkgs.nixlore.dev>
In-Reply-To: <201625@nixpkgs.nixlore.dev>
References: <201625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201625/commits/37f3bec3d6a5ec7694b031e938af2667aaa91135
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 7b2062f13059..fcd3a844c4f3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -399,6 +399,15 @@ rec {
       };
     };
 
+    lengthCheckedString = min: max: mkOptionType {
+      name = "str-with-min-${toString min}-and-max-${toString max}-chars";
+      description = if min == max
+        then "string with exactly ${toString min} chars."
+        else "string which must have at least ${toString min} and at most ${toString max} chars.";
+      inherit (types.str) merge;
+      check = x: isString x && lib.stringLength x >= min && lib.stringLength x <= max;
+    };
+
     str = mkOptionType {
       name = "str";
       description = "string";
