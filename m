From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/tests/misc.nix: Make storeDir-independent
Date: Wed, 06 Apr 2022 08:02:05 +0000
Message-ID: <167493.patch.3c6cef60a780@nixpkgs.nixlore.dev>
In-Reply-To: <167493@nixpkgs.nixlore.dev>
References: <167493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167493/commits/3c6cef60a780a5734785158d514f79389fa00f6b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and runnable without pkgs
---
 lib/tests/misc.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c7cef2a9059f..fcd5625eadfc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -189,7 +189,10 @@ runTests {
     expected = [ "A" "B" ];
   };
 
-  testSplitStringsDerivation = {
+  testSplitStringsDerivation =
+  if builtins.storeDir != "/nix/store"
+  then { expr = null; expected = null; }
+  else {
     expr = take 3  (strings.splitString "/" (derivation {
       name = "name";
       builder = "builder";
@@ -219,7 +222,9 @@ runTests {
             "${builtins.storeDir}/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11";
       in {
         storePath = isStorePath goodPath;
-        storePathDerivation = isStorePath (import ../.. { system = "x86_64-linux"; }).hello;
+        # This should work, but let's keep it lean.
+        # storePathDerivation = isStorePath (import ../.. { system = "x86_64-linux"; }).hello;
+        storePathDerivation = isStorePath (derivation { system = "x86_64-linux"; name = "bogus"; builder = "/nope"; });
         storePathAppendix = isStorePath
           "${goodPath}/bin/python";
         nonAbsolute = isStorePath (concatStrings (tail (stringToCharacters goodPath)));
