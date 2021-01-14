From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv: allow meta.broken to be a string
Date: Thu, 14 Jan 2021 22:21:22 +0000
Message-ID: <109407.patch.7e88ece477a7@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407/commits/7e88ece477a75c242ae37abf0a6ce1d6a87809d7
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md         | 2 +-
 pkgs/stdenv/generic/check-meta.nix | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index dd9f53258555..831d211ef6a4 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -163,7 +163,7 @@ meta.hydraPlatforms = [];
 
 ### `broken` {#var-meta-broken}
 
-If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed. Such packages should be removed from Nixpkgs eventually unless they are fixed.
+If set to `true`, the package is marked as "broken", meaning that it won’t show up in `nix-env -qa`, and cannot be built or installed. The same happens when set to a non empty string value, in which case the text will be included in the error message shown when trying to build this package. Such packages should be removed from Nixpkgs eventually unless they are fixed.
 
 ### `updateWalker` {#var-meta-updateWalker}
 
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index ac62ad30829a..8c8b60c80211 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -53,7 +53,7 @@ let
     hasLicense attrs &&
     isUnfree (lib.lists.toList attrs.meta.license);
 
-  isMarkedBroken = attrs: attrs.meta.broken or false;
+  isMarkedBroken = attrs: !builtins.elem attrs.meta.broken or false [ false "" ];
 
   hasUnsupportedPlatform = attrs:
     (!lib.lists.elem hostPlatform.system (attrs.meta.platforms or lib.platforms.all) ||
@@ -214,7 +214,7 @@ let
     priority = int;
     platforms = listOf str;
     hydraPlatforms = listOf str;
-    broken = bool;
+    broken = either bool str;
     unfree = bool;
     unsupported = bool;
     insecure = bool;
@@ -282,8 +282,9 @@ let
       { valid = false; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }
     else if hasBlocklistedLicense attrs then
       { valid = false; reason = "blocklisted"; errormsg = "has a blocklisted license (‘${showLicense attrs.meta.license}’)"; }
-    else if !allowBroken && attrs.meta.broken or false then
-      { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
+    else if !allowBroken && isMarkedBroken attrs then
+      let because = if lib.types.str.check attrs.meta.broken then " because ${attrs.meta.broken}" else ""; in
+      { valid = false; reason = "broken"; errormsg = "is marked as broken${because}"; }
     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
       { valid = false; reason = "unsupported"; errormsg = "is not supported on ‘${hostPlatform.system}’"; }
     else if !(hasAllowedInsecure attrs) then
