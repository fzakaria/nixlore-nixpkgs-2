From: "Poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] revert 'nixos/openldap: run in foreground mode'
Date: Mon, 11 Oct 2021 07:45:43 +0000
Message-ID: <141240.patch.22536db66108@nixpkgs.nixlore.dev>
In-Reply-To: <141240@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240/commits/22536db6610864a95e1b7cd6d5450c7bf4cddad9
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 5 ++++-
 nixos/tests/openldap.nix                      | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 6f63a93ad5ba..fadd42c93494 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -279,6 +279,7 @@ in {
       attrs = {
         objectClass = "olcGlobal";
         cn = "config";
+        olcPidFile = "/run/openldap/slapd.pid";
       };
       children."cn=schema".attrs = {
         cn = "schema";
@@ -311,8 +312,9 @@ in {
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
+        Type = "forking";
         ExecStart = lib.escapeShellArgs ([
-          "${openldap}/libexec/slapd" "-d" "0" "-F" configDir
+          "${openldap}/libexec/slapd" "-F" configDir
           "-h" (lib.concatStringsSep " " cfg.urlList)
         ]);
         StateDirectory = [ "openldap/slapd.d" ] ++ additionalStateDirectories;
@@ -320,6 +322,7 @@ in {
         RuntimeDirectory = "openldap";
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        PIDFile = cfg.settings.attrs.olcPidFile;
       };
     };
 
diff --git a/nixos/tests/openldap.nix b/nixos/tests/openldap.nix
index 48635a1d0dd4..8816746eabfa 100644
--- a/nixos/tests/openldap.nix
+++ b/nixos/tests/openldap.nix
@@ -97,6 +97,7 @@ in {
         cn: config
         objectClass: olcGlobal
         olcLogLevel: stats
+        olcPidFile: /run/openldap/slapd.pid
 
         dn: cn=schema,cn=config
         cn: schema
