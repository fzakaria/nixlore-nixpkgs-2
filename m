From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/pam: Fix description for entry type
Date: Thu, 26 Nov 2020 23:53:29 +0000
Message-ID: <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/4ad359662c4e244cf906273db11985ee0ae2d0c8
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index f6c6a5e2dfb4..28419173b935 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -60,7 +60,7 @@ let
   }) (x: includeType.check x.control);
 
   pamEntries = types.submodule {
-    options = listToAttrs (map (t: nameValuePair t (mkOption {
+    options = listToAttrs (map (type: nameValuePair type (mkOption {
       type = types.listOf (types.either pamRule pamInclude);
       default = [];
       description = "PAM entries for ${type} functionality";
