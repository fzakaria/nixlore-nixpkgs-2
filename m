From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix define eachSystem, mkApp, mkApp' and exec functions in /lib/default.nix
Date: Sat, 14 May 2022 11:40:44 +0000
Message-ID: <173006.patch.3adfb70b1a9d@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006/commits/3adfb70b1a9d32bc82178fe01f0f23a675b3a044
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 22eb5440c282..6bd24b43c57c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -62,7 +62,7 @@ let
     # linux kernel configuration
     kernel = callLibs ./kernel.nix;
 
-    inherit (self.flakes) callLocklessFlake;
+    inherit (self.flakes) callLocklessFlake eachSystem mkApp mkApp';
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
       hasAttr head isAttrs isBool isInt isList isString length
@@ -74,7 +74,7 @@ let
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction toFunction
-      toHexString toBaseDigits;
+      toHexString toBaseDigits exec;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
