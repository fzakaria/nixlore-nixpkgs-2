From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/openldap: Mention schemas in migration hint
Date: Mon, 03 Aug 2020 14:28:37 +0000
Message-ID: <94610.patch.2050376caee4@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610/commits/2050376caee44dd52e7aaa00a9bfac6b644e5bff
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index f9355201602c..9de4c7fa41be 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -411,8 +411,10 @@ in {
 
       After deploying this configuration, you can run:
         slapcat -F ${configDir} -n0 -H 'ldap:///???(!(objectClass=olcSchemaConfig))'
-      on the same host to print your current configuration in LDIF format,
-      which should be straightforward to convert into Nix settings.
+      on the same host to print your current configuration in LDIF format, which
+      should be straightforward to convert into Nix settings. This does not show
+      your schema configuration (as this is unnecessarily verbose users of the
+      default schemas), so be sure to migrate that as well.
     '') ++ (flatten (map (args@{old, new, ...}: lib.optional ((lib.hasAttr old cfg) && (lib.getAttr old cfg) != null) ''
       The attribute `services.openldap.${old}` is deprecated. Please set it to
       `null` and use the following option instead:
