From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.hs-client: make alias of hsd
Date: Sat, 19 Aug 2023 23:21:31 +0000
Message-ID: <250269.patch.f4c5b8747c85@nixpkgs.nixlore.dev>
In-Reply-To: <250269@nixpkgs.nixlore.dev>
References: <250269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250269/commits/f4c5b8747c85b4a8df0bf0f851e931ef55278161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former provides a subset of the executables of the latter.
---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 25 -------------------
 3 files changed, 1 insertion(+), 26 deletions(-)

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 659da294d8dd..01281902888a 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -69,6 +69,7 @@ mapAliases {
   glob = pkgs.node-glob; # added 2023-08-18
   inherit (pkgs) graphqurl; # added 2023-08-19
   gtop = pkgs.gtop; # added 2023-07-31
+  hs-client = pkgs.hsd; # added 2023-08-20
   inherit (pkgs) hsd; # added 2023-08-19
   inherit (pkgs) html-minifier; # added 2023-08-19
   inherit (pkgs) htmlhint; # added 2023-08-19
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index fc20a7e253eb..f28a56347cf9 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -147,7 +147,6 @@
 , "he"
 , "http-server"
 , "hs-airdrop"
-, "hs-client"
 , "ijavascript"
 , "inliner"
 , "imapnotify"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 07e1ada73e84..1578cf69c68f 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -90956,31 +90956,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  hs-client = nodeEnv.buildNodePackage {
-    name = "hs-client";
-    packageName = "hs-client";
-    version = "6.0.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/hs-client/-/hs-client-6.0.0.tgz";
-      sha512 = "zjAOSyMeDtzGpOmIg+GPgZ+D/3CHtswSSn0C1CJUcHL3goPr9Tmc5ZpBxQeFkwkAys3RADWPfxiWNcL8nvDCtQ==";
-    };
-    dependencies = [
-      sources."bcfg-0.2.1"
-      sources."bcurl-0.2.0"
-      sources."brq-0.1.8"
-      sources."bsert-0.0.12"
-      sources."bsock-0.1.9"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "HSD node and wallet client";
-      homepage = "https://github.com/handshake-org/hsd";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   ijavascript = nodeEnv.buildNodePackage {
     name = "ijavascript";
     packageName = "ijavascript";
