From: "Poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] fix default db location for old config style
Date: Mon, 11 Oct 2021 07:45:42 +0000
Message-ID: <141240.patch.57d580334377@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240/commits/57d580334377fe0089678e67a7b1c05b15ab7fdc
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index f5c2c17567ac..6f63a93ad5ba 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -111,7 +111,7 @@ in {
           olcDatabase = "{1}${database}";
           olcDbDirectory = lib.mkDefault (
             if versionAtLeast config.system.stateVersion "21.11"
-            then "/var/lib/openldap/slapd.d"
+            then "/var/lib/openldap/default"
             else "/var/db/openldap"
           );
         };
