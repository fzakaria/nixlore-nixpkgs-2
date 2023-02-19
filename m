From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] hello: Simplify
Date: Sun, 19 Feb 2023 23:31:11 +0000
Message-ID: <217243.patch.b2c0a997ebe2@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/b2c0a997ebe294e84c5334675cc915570fcc9bef
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index 08759f156abf..5585468c9a5c 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -2,7 +2,6 @@
 , lib
 , stdenv
 , fetchurl
-, nixos
 , testers
 , hello
 }:
@@ -18,23 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  __cleanAttrs = true;
-
   passthru.tests = {
     version = testers.testVersion { package = hello; };
-
-    invariant-under-noXlibs =
-      testers.testEqualDerivation
-        "hello must not be rebuilt when environment.noXlibs is set."
-        hello
-        (nixos { environment.noXlibs = true; }).pkgs.hello;
+    run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
   };
 
-  passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
-
-  # We allow `hello.src` to be used in tests and examples.
-  passthru.src = finalAttrs.src;
-
   meta = with lib; {
     description = "A program that produces a familiar, friendly greeting";
     longDescription = ''
