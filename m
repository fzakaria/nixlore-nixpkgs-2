From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hci: Fix hydraPlatforms
Date: Wed, 06 Oct 2021 10:55:47 +0000
Message-ID: <140745.patch.d8a63a370862@nixpkgs.nixlore.dev>
In-Reply-To: <140745@nixpkgs.nixlore.dev>
References: <140745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140745/commits/d8a63a370862a6dcec8e9eefe4c2677a4611b0e7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 46d9bb767422..203398c95d7d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1483,7 +1483,7 @@ self: super: {
     addBuildDepend
       (overrideCabal
         (unmarkBroken super.hercules-ci-cli)
-        (drv: { hydraPlatforms = [ super.hercules-ci-cli.meta.platforms ]; }))
+        (drv: { hydraPlatforms = super.hercules-ci-cli.meta.platforms; }))
       super.hercules-ci-optparse-applicative
   );
 
