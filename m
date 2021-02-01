From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hoogle: fix type for haskellPackages
Date: Mon, 01 Feb 2021 09:21:30 +0000
Message-ID: <111536.patch.5546dcf162bb@nixpkgs.nixlore.dev>
In-Reply-To: <111536@nixpkgs.nixlore.dev>
References: <111536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111536/commits/5546dcf162bba0f00070a285177e362f6d551893
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index bd55483f46d8..502e9792326e 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -41,7 +41,7 @@ in {
     haskellPackages = mkOption {
       description = "Which haskell package set to use.";
       default = pkgs.haskellPackages;
-      type = types.package;
+      type = types.functionTo (types.listOf types.package);
       defaultText = "pkgs.haskellPackages";
     };
 
