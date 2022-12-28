From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] lib.strings.isStorePath: Use isSimpleCoercibleToString
Date: Wed, 28 Dec 2022 23:05:18 +0000
Message-ID: <208168.patch.2b4a8db03264@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168/commits/2b4a8db032643ae61a3b05c24d121e124e0f8414
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expecting no change in behavior.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 039a9ed1db1c..5fba13822e3f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -829,7 +829,7 @@ rec {
        => false
   */
   isStorePath = x:
-    if !(isList x) && isCoercibleToString x then
+    if isSimpleCoercibleToString x then
       let str = toString x; in
       substring 0 1 str == "/"
       && dirOf str == storeDir
