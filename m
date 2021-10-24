From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] lib.{literalExpression, literalDocBook}: init as shims
Date: Sun, 24 Oct 2021 09:54:47 +0000
Message-ID: <142728.patch.dcfdb79b0984@nixpkgs.nixlore.dev>
In-Reply-To: <142728@nixpkgs.nixlore.dev>
References: <142728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142728/commits/dcfdb79b0984169e60142e52616b4cc3fe9908fc
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compatibility shims for https://github.com/NixOS/nixpkgs/pull/136909
---
 lib/default.nix | 4 ++--
 lib/options.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index ccae0bbc3ab4..1a4c2c6d556b 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -123,8 +123,8 @@ let
     inherit (self.options) isOption mkEnableOption mkSinkUndeclaredOptions
       mergeDefaultOption mergeOneOption mergeEqualOption getValues
       getFiles optionAttrSetToDocList optionAttrSetToDocList'
-      scrubOptionValue literalExample showOption showFiles
-      unknownModule mkOption;
+      scrubOptionValue literalExpression literalExample literalDocBook
+      showOption showFiles unknownModule mkOption;
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
       isOptionType mkOptionType;
     inherit (self.asserts)
diff --git a/lib/options.nix b/lib/options.nix
index 87cd8b797969..e8a020c8bf42 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -217,6 +217,10 @@ rec {
   */
   literalExample = text: { _type = "literalExample"; inherit text; };
 
+  # Compatibility shims for https://github.com/NixOS/nixpkgs/pull/136909
+  literalExpression = literalExample;
+  literalDocBook = literalExample;
+
   # Helper functions.
 
   /* Convert an option, described as a list of the option parts in to a
