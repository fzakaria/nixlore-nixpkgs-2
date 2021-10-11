From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixos/openldap: fix declarativeContents assertion
Date: Mon, 11 Oct 2021 07:45:37 +0000
Message-ID: <141240.patch.5e3785fcdd18@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240/commits/5e3785fcdd187859d70736008c8d29effa9675e3
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 3feb77d2fa95..4c735f90fb6f 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -262,7 +262,7 @@ in {
       assertion = ((getAttr opt cfg) != "_mkMergedOptionModule") -> (cfg.database != "_mkMergedOptionModule");
       message = "Legacy OpenLDAP option `services.openldap.${opt}` requires `services.openldap.database` (use value \"mdb\" if unsure)";
     }) legacyOptions ++ map (dn: {
-      assertion = dataDirsMap ? dn;
+      assertion = dataDirsMap ? "${dn}";
       message = ''
         declarative DB ${dn} does not exist in "servies.openldap.settings" or it exists but the "olcDbDirectory"
         is not prefixed by "/var/lib/openldap/"
