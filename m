From: "Poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] fix openldap tests
Date: Mon, 11 Oct 2021 07:45:41 +0000
Message-ID: <141240.patch.6fec9cfd85ce@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240/commits/6fec9cfd85cedb3c3f65fa175908d13b3277987d
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openldap.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/openldap.nix b/nixos/tests/openldap.nix
index f1a39ad7dde2..48635a1d0dd4 100644
--- a/nixos/tests/openldap.nix
+++ b/nixos/tests/openldap.nix
@@ -42,7 +42,7 @@ in {
               attrs = {
                 objectClass = [ "olcDatabaseConfig" "olcMdbConfig" ];
                 olcDatabase = "{1}mdb";
-                olcDbDirectory = "/var/db/openldap";
+                olcDbDirectory = "/var/lib/openldap/current";
                 olcSuffix = "dc=example";
                 olcRootDN = {
                   # cn=root,dc=example
@@ -97,7 +97,6 @@ in {
         cn: config
         objectClass: olcGlobal
         olcLogLevel: stats
-        olcPidFile: /run/slapd/slapd.pid
 
         dn: cn=schema,cn=config
         cn: schema
