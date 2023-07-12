From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] tests.trivial-builders: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:05 +0000
Message-ID: <243023.patch.1961b55d44c7@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/1961b55d44c7dfd76398dfc863204e6010abe0ca
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/test-overriding.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
index a16bbbee1b1b..da0485c6b3d6 100644
--- a/pkgs/build-support/trivial-builders/test-overriding.nix
+++ b/pkgs/build-support/trivial-builders/test-overriding.nix
@@ -36,7 +36,7 @@ let
   # building this derivation would fail without overriding
   textFileCase = writeTextFile {
     name = "test-trivial-overriding-text-file";
-    checkPhase = "false";
+    derivationArgs.installCheckPhase = "false";
     text = ''
       #!${runtimeShell}
       echo success
@@ -55,7 +55,7 @@ let
     # in nix: With `assertFail` we want to make sure that the default
     # `checkPhase` would fail if extglob was used in the script.
     assertFail = x: x.overrideAttrs (old: {
-      checkPhase = ''
+      installCheckPhase = ''
         if
           ${old.checkPhase}
         then exit 1; fi
@@ -81,7 +81,7 @@ let
     binFail = mkCase binCase "fail" true;
     # Check that we can also override plain writeTextFile
     textFileSuccess = textFileCase.overrideAttrs (_: {
-      checkPhase = "true";
+      installCheckPhase = "true";
     });
   };
 
