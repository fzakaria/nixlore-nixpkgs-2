From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] lib.types.path: Do not allow lists of strings
Date: Wed, 28 Dec 2022 23:05:23 +0000
Message-ID: <208168.patch.29efb2c438ba@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168/commits/29efb2c438ba2dd04d545c67a22d1e64576de9f4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b5ac0369c539..deeff36b4a4a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -54,7 +54,6 @@ let
     concatStringsSep
     escapeNixString
     hasInfix
-    isMoreCoercibleToString
     isSimpleCoercibleToString
     ;
   inherit (lib.trivial)
@@ -480,7 +479,7 @@ rec {
     path = mkOptionType {
       name = "path";
       descriptionClass = "noun";
-      check = x: isMoreCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
+      check = x: isSimpleCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
       merge = mergeEqualOption;
     };
 
