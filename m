From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nodePackages.coc-imselect: drop
Date: Mon, 21 Aug 2023 18:53:13 +0000
Message-ID: <250592.patch.1472f0e8b9a1@nixpkgs.nixlore.dev>
In-Reply-To: <250592@nixpkgs.nixlore.dev>
References: <250592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250592/commits/1472f0e8b9a116337cc0da7afac5b647fdf412e3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked broken in May 2020:
https://github.com/NixOS/nixpkgs/commit/db062297cb47cb811021d527582d7a360ba1bd86
---
 .../editors/vim/plugins/overrides.nix           |  1 -
 pkgs/development/node-packages/aliases.nix      |  1 +
 .../node-packages/node-packages.json            |  1 -
 .../development/node-packages/node-packages.nix | 17 -----------------
 pkgs/development/node-packages/overrides.nix    |  4 ----
 5 files changed, 1 insertion(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 68d1648bc73b9..0751740059afb 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1635,7 +1635,6 @@ self: super: {
       "coc-haxe"
       "coc-highlight"
       "coc-html"
-      "coc-imselect"
       "coc-java"
       "coc-jest"
       "coc-json"
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 424fd6938b063..961359c8f6971 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -54,6 +54,7 @@ mapAliases {
   inherit (pkgs) carto; # added 2023-08-17
   castnow = pkgs.castnow; # added 2023-07-30
   inherit (pkgs) clean-css-cli; # added 2023-08-18
+  coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
   inherit (pkgs) configurable-http-proxy; # added 2023-08-19
   inherit (pkgs) cordova; # added 2023-08-18
   eask = pkgs.eask; # added 2023-08-17
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 5c344a80f9956..26b156b891de0 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -57,7 +57,6 @@
 , "coc-haxe"
 , "coc-highlight"
 , "coc-html"
-, "coc-imselect"
 , "coc-java"
 , "coc-jest"
 , "coc-json"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 44a0122b72851..edede368f0da4 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -91203,23 +91203,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-imselect = nodeEnv.buildNodePackage {
-    name = "coc-imselect";
-    packageName = "coc-imselect";
-    version = "0.0.15";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-imselect/-/coc-imselect-0.0.15.tgz";
-      sha512 = "CtKPtAx7s1PTxbuYp4PmUq6Pmwt4HmLcNk39bvjzajR+5sx67N7MjHvF51oDTIqJA/9mxb+prqMcmPfnTYo5Eg==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Input method extension for coc.nvim on mac.";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-java = nodeEnv.buildNodePackage {
     name = "coc-java";
     packageName = "coc-java";
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index af74c82505011..0ff06f818a8f3 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -92,10 +92,6 @@ final: prev: {
     '';
   };
 
-  coc-imselect = prev.coc-imselect.override (oldAttrs: {
-    meta = oldAttrs.meta // { broken = since "10"; };
-  });
-
   dat = prev.dat.override (oldAttrs: {
     buildInputs = [ final.node-gyp-build pkgs.libtool pkgs.autoconf pkgs.automake ];
     meta = oldAttrs.meta // { broken = since "12"; };
