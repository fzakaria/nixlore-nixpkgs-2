From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.modules: Define mergeOneOption in terms of mergeUniqueOption
Date: Mon, 24 Jan 2022 12:42:21 +0000
Message-ID: <156503.patch.8691ab3d47f1@nixpkgs.nixlore.dev>
In-Reply-To: <156503@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503/commits/8691ab3d47f1f9f94b51357fba7b8133cc8bcd88
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 44ec335545ca..ffe4b2651661 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -128,11 +128,7 @@ rec {
     else if all isInt list && all (x: x == head list) list then head list
     else throw "Cannot merge definitions of `${showOption loc}'. Definition values:${showDefs defs}";
 
-  mergeOneOption = loc: defs:
-    if defs == [] then abort "This case should never happen."
-    else if length defs != 1 then
-      throw "The unique option `${showOption loc}' is defined multiple times. Definition values:${showDefs defs}"
-    else (head defs).value;
+  mergeOneOption = mergeUniqueOption { message = ""; };
 
   mergeUniqueOption = { message }: loc: defs:
     if length defs == 1
