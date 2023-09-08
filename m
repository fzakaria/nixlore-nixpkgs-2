From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv.buildApp: fix after callPackage switch
Date: Fri, 08 Sep 2023 14:55:25 +0000
Message-ID: <254054.patch.6d61a3dba46e@nixpkgs.nixlore.dev>
In-Reply-To: <254054@nixpkgs.nixlore.dev>
References: <254054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254054/commits/6d61a3dba46ebc7522fca6e95c400a63c04cc449
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.functionArgs doesn't work with (callPackage composeAndroidPackages { .. })

(cherry picked from commit 5cedb097a0a07c36125e274404b67ed9c51d88b0)
---
 pkgs/development/mobile/androidenv/build-app.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/build-app.nix b/pkgs/development/mobile/androidenv/build-app.nix
index 7e34c34607eb..18e59f0bd0d6 100644
--- a/pkgs/development/mobile/androidenv/build-app.nix
+++ b/pkgs/development/mobile/androidenv/build-app.nix
@@ -9,7 +9,7 @@
 assert release -> keyStore != null && keyAlias != null && keyStorePassword != null && keyAliasPassword != null;
 
 let
-  androidSdkFormalArgs = builtins.functionArgs composeAndroidPackages;
+  androidSdkFormalArgs = lib.functionArgs composeAndroidPackages;
   androidArgs = builtins.intersectAttrs androidSdkFormalArgs args;
   androidsdk = (composeAndroidPackages androidArgs).androidsdk;
 
