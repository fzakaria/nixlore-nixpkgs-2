From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Sun, 15 Jan 2023 19:37:55 +0000
Message-ID: <210701.r1249333201@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#pullrequestreview-1249333201
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the missing settings, I think I found the culprit (the missing `config` in the `siteOpts` function parameter). Since I wasn't able to propose changes for that in the review, so here is a patch :D
```patch
From 56a5da75850ad028f85f1cdcb8a1c2b3b639a3b6 Mon Sep 17 00:00:00 2001
From: Moritz 'e1mo' Fromm <git@e1mo.de>
Date: Sun, 15 Jan 2023 20:32:58 +0100
Subject: [PATCH] Fix missing settings

---
 nixos/modules/services/web-apps/wordpress.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 1bb304cf691..2274e03483c 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -52,7 +52,7 @@ let
   } // cfg.settings;
 
   wpConfig = hostName: cfg: let
-    conf_gen = c: mapAttrsToList (k: v: "define('${k}', ${mkPhpValue v});") cfg.settings;
+    conf_gen = c: mapAttrsToList (k: v: "define('${k}', ${mkPhpValue v});") cfg.mergedConfig;
   in pkgs.writeTextFile {
     name = "wp-config-${hostName}.php";
     text = ''
@@ -104,7 +104,7 @@ let
     fi
   '';
 
-  siteOpts = { lib, name, ... }:
+  siteOpts = { lib, name, config, ... }:
     {
       options = {
         package = mkOption {
@@ -312,6 +312,7 @@ let
 
         settings = mkOption {
           type = types.attrsOf types.anything;
+          default = {};
           description = lib.mdDoc ''
             Structural Wordpress configuration.
             Refer to <https://developer.wordpress.org/apis/wp-config-php>
-- 
2.38.1
```
The other changes are also in the review-proposals (they were required needed to make the test pass).
