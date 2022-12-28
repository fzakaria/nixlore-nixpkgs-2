From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] lib.types.anything: Use isSimpleCoercibleToString
Date: Wed, 28 Dec 2022 23:05:20 +0000
Message-ID: <208168.patch.3a4c9bdbe619@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168/commits/3a4c9bdbe619ed235aab005c5f162879c2ed6039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expecting no change in behavior.
---
 lib/types.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index e741bec6c29d..a99872d2f96b 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -55,6 +55,7 @@ let
     escapeNixString
     hasInfix
     isCoercibleToString
+    isSimpleCoercibleToString
     ;
   inherit (lib.trivial)
     boolToString
@@ -227,7 +228,7 @@ rec {
       merge = loc: defs:
         let
           getType = value:
-            if isAttrs value && isCoercibleToString value
+            if isAttrs value && isSimpleCoercibleToString value
             then "stringCoercibleSet"
             else builtins.typeOf value;
 
