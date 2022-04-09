From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib: add callLocklessFlake
Date: Sat, 09 Apr 2022 00:21:33 +0000
Message-ID: <167947.patch.c190b08bb779@nixpkgs.nixlore.dev>
In-Reply-To: <167947@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947/commits/c190b08bb7793004a4706e008a7d0f9b2be3df70
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially a copy of the function of the same name, from
flake-compat. callLocklessFlake is useful when trying to utilise a
flake.nix without a lock file, often for when you want to create a
subflake from within a parent flake.

Co-authored-by: Tom Bereknyei <tomberek@gmail.com>
Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/default.nix |  2 +-
 lib/trivial.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 1f06283790a8..7d20acc67948 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -64,7 +64,7 @@ let
       hasAttr head isAttrs isBool isInt isList isString length
       lessThan listToAttrs pathExists readFile replaceStrings seq
       stringLength sub substring tail trace;
-    inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
+    inherit (self.trivial) id callLocklessFlake const pipe concat or and bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 18616a189c26..0b9b6bd910f0 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -13,6 +13,22 @@ rec {
     # The value to return
     x: x;
 
+  /* imports a flake.nix without acknowledging its lock file, useful for
+     referencing subflakes from a parent flake. The second argument allows
+     specifying the inputs of this flake.
+
+     Example:
+       callLocklessFlake {
+         path = ./directoryContainingFlake;
+         inputs = { inherit nixpkgs; };
+       }
+  */
+  callLocklessFlake = { path, inputs ? {} }: let
+    self = {outPath = path;} //
+    ((import (path + "/flake.nix")).outputs (inputs // {self = self;}));
+  in
+    self;
+
   /* The constant function
 
      Ignores the second argument. If called with only one argument,
