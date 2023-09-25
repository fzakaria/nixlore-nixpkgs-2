From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] replaceDependencies: show warnings as such
Date: Mon, 25 Sep 2023 09:20:17 +0000
Message-ID: <257234.patch.3b78fd146a60@nixpkgs.nixlore.dev>
In-Reply-To: <257234@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234/commits/3b78fd146a606dbe5d5f8a340c587edb7af249ab
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/replace-dependencies.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
index c276b3e09e49..780ede9d019a 100644
--- a/pkgs/build-support/replace-dependencies.nix
+++ b/pkgs/build-support/replace-dependencies.nix
@@ -42,7 +42,6 @@
 let
   inherit (builtins) unsafeDiscardStringContext appendContext;
   inherit (lib)
-    trace
     listToAttrs
     isStorePath
     readFile
@@ -55,7 +54,7 @@ let
   inherit (lib.attrsets) mergeAttrsList;
 
   toContextlessString = x: unsafeDiscardStringContext (toString x);
-  warn = if verbose then trace else (x: y: y);
+  warn = if verbose then lib.warn else (x: y: y);
 
   referencesOf =
     drv:
