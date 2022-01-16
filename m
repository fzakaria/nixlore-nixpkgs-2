From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] keycloak service: use 'attrsOf anything' for extraConfig
Date: Sun, 16 Jan 2022 10:31:54 +0000
Message-ID: <155201.patch.67bcf3575603@nixpkgs.nixlore.dev>
In-Reply-To: <155201@nixpkgs.nixlore.dev>
References: <155201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155201/commits/67bcf3575603008a20cfeed17923ea54881b6db2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a42abe27c0b58749f1c563fc77305d145c739746)
---
 nixos/modules/services/web-apps/keycloak.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index df39d2613efb..106ef9ede1a2 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -227,7 +227,7 @@ in
     };
 
     extraConfig = lib.mkOption {
-      type = lib.types.attrs;
+      type = lib.types.attrsOf lib.types.anything;
       default = { };
       example = lib.literalExpression ''
         {
