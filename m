From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "androidenv: do not copy verbosely"
Date: Sat, 30 Jan 2021 04:36:43 +0000
Message-ID: <111255.patch.e1ee08a198ed@nixpkgs.nixlore.dev>
In-Reply-To: <111255@nixpkgs.nixlore.dev>
References: <111255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111255/commits/e1ee08a198ed4efc7402c2c80eb62cb7ec987c86
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misinterpreted the hydra error. The package is actually too large for
Hydra to store. The verbose copying is fine, and probably helpful since
the build output is otherwise very sparse.

This reverts commit b98bfb6536d3e3aa5f47e028aa3311fb5be7fe0c.
---
 pkgs/development/mobile/androidenv/deploy-androidpackage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackage.nix b/pkgs/development/mobile/androidenv/deploy-androidpackage.nix
index f23558ebc5c4..4f9db98c0062 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackage.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackage.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation ({
     packageBaseDir=$out/libexec/android-sdk/${package.path}
     mkdir -p $packageBaseDir
     cd $packageBaseDir
-    cp -a $sourceRoot/* .
+    cp -av $sourceRoot/* .
     ${patchInstructions}
   '';
 
