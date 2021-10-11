From: "Poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] use stateVersion for backward compatibility
Date: Mon, 11 Oct 2021 07:45:40 +0000
Message-ID: <141240.patch.328b3924c165@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240/commits/328b3924c165f0e5ce4042d462a5f8c8dd94726f
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 1867049add11..f5c2c17567ac 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -109,7 +109,11 @@ in {
           # objectClass is case-insensitive, so don't need to capitalize ${database}
           objectClass = [ "olcdatabaseconfig" "olc${database}config" ];
           olcDatabase = "{1}${database}";
-          olcDbDirectory = lib.mkDefault "/var/lib/openldap/slapd.d";
+          olcDbDirectory = lib.mkDefault (
+            if versionAtLeast config.system.stateVersion "21.11"
+            then "/var/lib/openldap/slapd.d"
+            else "/var/db/openldap"
+          );
         };
         "cn=schema".includes = lib.mkDefault (
           map (schema: "${openldap}/etc/schema/${schema}.ldif") [ "core" "cosine" "inetorgperson" "nis" ]
