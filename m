From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/trivial: add lib.boolToCMakeString
Date: Thu, 18 Aug 2022 21:05:56 +0000
Message-ID: <187347.patch.d3db6f160a21@nixpkgs.nixlore.dev>
In-Reply-To: <187347@nixpkgs.nixlore.dev>
References: <187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187347/commits/d3db6f160a216bf38b15e99708709f9cd8623524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to not reinvent the function in many cmake based packages
---
 lib/default.nix | 2 +-
 lib/trivial.nix | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index e2a93e63ac1f..9858c2c93dbd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -66,7 +66,7 @@ let
       lessThan listToAttrs pathExists readFile replaceStrings seq
       stringLength sub substring tail trace;
     inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
-      bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
+      bitNot boolToString boolToCMakeString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 5d4fad8266bc..9b1bfb0fb2ed 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -113,6 +113,12 @@ rec {
   */
   boolToString = b: if b then "true" else "false";
 
+  /* Convert a boolean to a CMake string.
+
+     Type: boolToCMakeString :: bool -> string
+  */
+  boolToCMakeString = b: if b then "ON" else "OFF";
+
   /* Merge two attribute sets shallowly, right side trumps left
 
      mergeAttrs :: attrs -> attrs -> attrs
